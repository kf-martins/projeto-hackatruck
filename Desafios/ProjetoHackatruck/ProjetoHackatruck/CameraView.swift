//
//  CameraView.swift
//  ProjetoHackatruck
//
//  Created by Turma01-26 on 02/10/25.
//

import SwiftUI

struct Camera: UIViewControllerRepresentable {
    
    func makeUIViewController(context: Context) -> CameraViewController {
        let cameraVC = CameraViewController()
        return cameraVC
    }
    
    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {
        
    }
}

struct CameraView: View {
    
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
            Camera()
                .ignoresSafeArea()
        }
    }
}
