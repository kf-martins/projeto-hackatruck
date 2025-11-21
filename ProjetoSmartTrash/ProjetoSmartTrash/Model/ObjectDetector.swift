//import SwiftUI
//import Vision
//import CoreML
//
//struct Detection: Identifiable {
//    let id = UUID()
//    let box: CGRect
//    let label: String
//    let confidence: Float
//}
//
//class ObjectDetector: ObservableObject {
//    @Published var detections: [Detection] = []
//    private var visionModel: VNCoreMLModel?
//    
//    
//    //inicializador do modelo
//    init() {
//        setupModel()
//    }
//    
//    //set modelo
//    func setupModel() {
//        guard let modelURL = Bundle.main.url(forResource: "YOLOv3Tiny", withExtension: "mlmodelc") else {
//            print("ERRO: Modelo não encontrado no projeto.")
//            return
//        }
//        do {
//            let model = try MLModel(contentsOf: modelURL)
//            self.visionModel = try VNCoreMLModel(for: model)
//            print("Modelo carregado com sucesso.")
//        } catch {
//            print("ERRO: Não foi possível carregar o modelo: \(error)")
//        }
//    }
//    
//    
//    // A função predict agora recebe o 'trashManager' para poder chamar a função de update.
//    func predict(on image: UIImage, trashManager: LixeiraViewModel) {
//        guard let model = self.visionModel else {
//            print("ERRO: Modelo não está carregado.")
//            return
//        }
//        guard let cgImage = image.cgImage else { return }
//        
//        let request = VNCoreMLRequest(model: model) { (request, error) in
//            // Passamos o trashManager para a função que processa os resultados.
//            self.processResults(request.results, trashManager: trashManager)
//        }
//        
//        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
//        
//        do {
//            try handler.perform([request])
//        } catch {
//            print("ERRO: Falha ao realizar a predição: \(error)")
//        }
//    }
//    
//    
//    // A função processResults agora contém a lógica para decidir se atualiza a lixeira.
//    private func processResults(_ results: [Any]?, trashManager: LixeiraViewModel) {
//        var humanoDetectadoComConfianca = false
//        var newDetections: [Detection] = []
//        
//        if let observations = results as? [VNRecognizedObjectObservation] {
//            for observation in observations {
//                if let topLabel = observation.labels.first {
//                    
//                    // Verificamos se é uma pessoa com confiança suficiente
//                    if topLabel.identifier == "person" && topLabel.confidence >= 0.75 {
//                        print("🤖 IA: Humano detectado com confiança de \(topLabel.confidence * 100)%!")
//                        humanoDetectadoComConfianca = true
//                        
//                        let detection = Detection(
//                            box: observation.boundingBox,
//                            label: topLabel.identifier,
//                            confidence: topLabel.confidence
//                        )
//                        newDetections.append(detection)
//                    }
//                }
//            }
//            
//            // Se um humano foi detectado, chamamos a função de update.
//            if humanoDetectadoComConfianca {
//                // Pegamos a primeira lixeira da lista para nosso teste.
//                if var primeiraLixeira = trashManager.lix.first {
//                    print("📤 Enviando comando para abrir a lixeira: \(primeiraLixeira.nome)")
//                    
//                    // Modificamos o estado da lixeira e enviamos o objeto inteiro
//                    primeiraLixeira.presencahumano = 1
//                    trashManager.update(lixeiraItem: primeiraLixeira)
//                } else {
//                    print("⚠️ Aviso: Nenhuma lixeira carregada. Chame a função fetch() primeiro.")
//                }
//            }
//            if !humanoDetectadoComConfianca {
//                // Pegamos a primeira lixeira da lista para nosso teste.
//                if var primeiraLixeira = trashManager.lix.first {
//                    print("📤 Enviando comando para abrir a lixeira: \(primeiraLixeira.nome)")
//                    
//                    // Modificamos o estado da lixeira e enviamos o objeto inteiro
//                    primeiraLixeira.presencahumano = 0
//                    trashManager.update(lixeiraItem: primeiraLixeira)
//                } else {
//                    print("⚠️ Aviso: Nenhuma lixeira carregada. Chame a função fetch() primeiro.")
//                }
//            }
//            
//            DispatchQueue.main.async {
//                self.detections = newDetections
//            }
//        }
//    }
//}
