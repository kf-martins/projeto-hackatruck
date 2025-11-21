import SwiftUI

struct Camera: UIViewControllerRepresentable {
    
    var viewModel: LixeiraViewModel
    var lixeira: LixeiraModel
    
    func makeUIViewController(context: Context) -> CameraViewController {
        let cameraVC = CameraViewController()
        cameraVC.viewModel = self.viewModel
        cameraVC.lixeiraParaAtualizar = self.lixeira
        return cameraVC
    }
    
    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {
        
    }
}


struct CameraView: View {
    
    var viewModel: LixeiraViewModel
    var lixeira: LixeiraModel
    
    @State private var isShowingCamera = false
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "camera.viewfinder")
                .imageScale(.large)
                .font(.largeTitle)
            
            Text("Câmera com AVFoundation")
            
            Button("Abrir Câmera") {
                isShowingCamera = true
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .fullScreenCover(isPresented: $isShowingCamera) {
            Camera(viewModel: viewModel, lixeira: lixeira)
                .ignoresSafeArea()
        }
//        .onAppear() {
//            viewModel.fetch()
//        }
    }
}

#Preview {
    CameraView(
        viewModel: LixeiraViewModel(),
        lixeira: LixeiraModel(id: "ID_Exemplo", rev: "REV_Exemplo", nome: "Lixeira do Preview", lat: 0, long: 0, presencahumano: 0)
    )
}
