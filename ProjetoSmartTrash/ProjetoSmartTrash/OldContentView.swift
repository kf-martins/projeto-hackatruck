////
////  OldContentView.swift
////  ProjetoSmartTrash
////
////  Created by Turma01-17 on 07/10/25.
////
//
//import SwiftUI
//
//
//struct OldContentView: View {
//    
//    @StateObject private var detector = ObjectDetector()
//    @StateObject public var teste = LixeiraViewModel()
//    private let imageName = "pessoa1"
//    
//    var body: some View {
//        VStack {
//            Text("Detecção com YOLOv3-Tiny")
//                .font(.largeTitle)
//                .padding()
//
//            ZStack {
//                Image(imageName)
//                    .resizable()
//                    .scaledToFit()
//                
//                GeometryReader { geometry in
//                    ForEach(detector.detections) { detection in
//                        let transformedBox = transformBoundingBox(box: detection.box, in: geometry.size)
//                        
//                        Rectangle()
//                            .stroke(Color.red, lineWidth: 2)
//                            .frame(width: transformedBox.width, height: transformedBox.height)
//                            .position(x: transformedBox.midX, y: transformedBox.midY)
//                        
//                        Text("\(detection.label) \(String(format: "%.0f%%", detection.confidence * 100))")
//                            .font(.caption)
//                            .foregroundColor(.white)
//                            .padding(3)
//                            .background(Color.red)
//                            .position(x: transformedBox.midX, y: transformedBox.minY - 10)
//                    }
//                }
//            }
//            .padding()
//
//            // Botão para iniciar a detecção e a lógica de update
//            Button(action: {
//                if let image = UIImage(named: imageName) {
//                    teste.fetch()
//                    // Ao clicar, passamos o nosso gerenciador 'teste' para a função de predição.
//                    // O detector vai cuidar do resto.
//                    detector.predict(on: image, trashManager: teste)
//                    
//                }
//            }) {
//                Text("Analisar Presença Humana")
//                    .padding()
//                    .foregroundColor(.white)
//                    .background(Color.green)
//                    .cornerRadius(10)
//            }
//            Spacer()
//        }
//        .onAppear {
//            // Carrega a lista de lixeiras assim que a tela aparece.
//            // É essencial para sabermos qual lixeira atualizar.
//            teste.fetch()
//        }
//    }
//    
//    private func transformBoundingBox(box: CGRect, in viewSize: CGSize) -> CGRect {
//        let newOrigin = CGPoint(x: box.minX * viewSize.width, y: (1 - box.maxY) * viewSize.height)
//        let newSize = CGSize(width: box.width * viewSize.width, height: box.height * viewSize.height)
//        return CGRect(origin: newOrigin, size: newSize)
//    }
//}
//
//#Preview {
//    OldContentView()
//}
