//
//  LixeiraDetailView.swift
//  ProjetoSmartTrash
//
//  Created by Turma01-17 on 07/10/25.
//
import SwiftUI

struct PercentBar: View {
    var progress: Double
    
    private var progressGradient: LinearGradient {
        let colors: [Color]
        if progress < 0.6 {
            colors = [.green, .cyan]
        } else if progress < 0.85 {
            colors = [.yellow, .orange]
        } else {
            colors = [.red, .pink]
        }
        return LinearGradient(gradient: Gradient(colors: colors), startPoint: .leading, endPoint: .trailing)
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(.black.opacity(0.2))
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())
                
                Capsule()
                    .fill(progressGradient)
                    .frame(width: geometry.size.width * CGFloat(min(progress, 1.0)))
                    .animation(.snappy, value: progress)
                
                Text("\(Int((min(progress, 1.0) * 100).rounded()))%")
                    .font(.caption.bold())
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.4), radius: 1)
                    .padding(.leading, 8)
            }
        }
        .frame(height: 24)
    }
}

struct LixeiraDetailView: View {
    
    var lixeira: LixeiraModel
    @ObservedObject var viewModel: LixeiraViewModel
    
    @State private var nivelDeLixo: Double = 0.75
    @State private var animacaoDeEntrada = false
    @State private var showingCamera = false
    
    @State private var isUpdating = false
    
    private var lixeiraAtualizada: LixeiraModel {
        viewModel.lix.first { $0.id == lixeira.id } ?? lixeira
    }
    
    private var isLocked: Bool {
        lixeiraAtualizada.presencahumano == 0
    }
    
    var body: some View {
        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [Color(.systemGray5), Color(.systemGray6)]),
                center: .top,
                startRadius: 5,
                endRadius: 800
            )
            .ignoresSafeArea()
            
            VStack(spacing: 25) {
                VStack(spacing: 15) {
                    Label(
                        title: { Text(lixeira.nome).font(.headline).fontWeight(.bold) },
                        icon: { Image(systemName: "pin.fill").foregroundStyle(.secondary) }
                    )
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack(spacing: 20) {
                        
                        ZStack {
                            
                            Circle()
                                .stroke(Color.black.opacity(0.1), lineWidth: 8)
                            
                            Circle()
                                .trim(from: 0, to: animacaoDeEntrada ? nivelDeLixo : 0)
                                .stroke(
                                    LinearGradient(colors: [.cyan, .green, .yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing),
                                    style: StrokeStyle(lineWidth: 8, lineCap: .round)
                                )
                                .rotationEffect(.degrees(-90))
                            
                            Image(systemName: "trash.circle.fill")
                                .font(.system(size: 80))
                                .foregroundStyle(
                                    nivelDeLixo < 0.85 ?
                                    LinearGradient(colors: [.green, .mint], startPoint: .top, endPoint: .bottom) :
                                        LinearGradient(colors: [.red, .orange], startPoint: .top, endPoint: .bottom)
                                )
                        }
                        .frame(width: 100, height: 100)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Nível da Lixeira")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            PercentBar(progress: nivelDeLixo)
                        }
                    }
                }
                .padding(20)
                .background(.thinMaterial)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
                .opacity(animacaoDeEntrada ? 1 : 0)
                .offset(y: animacaoDeEntrada ? 0 : 30)
                
//                Button(action: {
//                    var lixeiraParaAtualizar = self.lixeiraAtualizada
//                    
//                    lixeiraParaAtualizar.presencahumano = lixeiraParaAtualizar.presencahumano == 0 ? 1 : 0
//                    
//                    withAnimation(.snappy) {
//                        viewModel.update(lixeiraItem: lixeiraParaAtualizar)
//                    }
//                }) {
//                    Label(
//                        title: { Text(isLocked ? "Travado" : "Destravado").bold() },
//                        icon: { Image(systemName: isLocked ? "lock.fill" : "lock.open.fill") }
//                    )
//                    .symbolEffect(.bounce, value: isLocked)
//                    .font(.title2)
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background {
//                        isLocked ?
//                        LinearGradient(colors: [.red, .pink], startPoint: .top, endPoint: .bottom) :
//                        LinearGradient(colors: [.green, .teal], startPoint: .top, endPoint: .bottom)
//                    }
//                    .clipShape(Capsule())
//                    .shadow(color: (isLocked ? Color.red : Color.green).opacity(0.4), radius: 8, y: 4)
//                }

                Button(action: {
                    isUpdating = true
                    
                    var lixeiraParaAtualizar = self.lixeiraAtualizada
                    lixeiraParaAtualizar.presencahumano = lixeiraParaAtualizar.presencahumano == 0 ? 1 : 0
                    
                    withAnimation(.snappy) {
                        viewModel.update(lixeiraItem: lixeiraParaAtualizar) { success in                           
                            isUpdating = false
                            
                            if !success {
                                print("A atualização falhou.")
                            }
                        }
                    }
                }) {
                    if isUpdating {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Label(
                            title: { Text(isLocked ? "Travado" : "Destravado").bold() },
                            icon: { Image(systemName: isLocked ? "lock.fill" : "lock.open.fill") }
                        )
                        .symbolEffect(.bounce, value: isLocked)
                    }
                }
                .font(.title2)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 58) // Define uma altura fixa para evitar que o botão "pule" de tamanho
                .padding(.horizontal)
                .background {
                    isLocked ?
                    LinearGradient(colors: [.red, .pink], startPoint: .top, endPoint: .bottom) :
                    LinearGradient(colors: [.green, .teal], startPoint: .top, endPoint: .bottom)
                }
                .clipShape(Capsule())
                .shadow(color: (isLocked ? Color.red : Color.green).opacity(0.4), radius: 8, y: 4)
                .disabled(isUpdating)
                .opacity(isUpdating ? 0.7 : 1.0)
                .animation(.easeInOut(duration: 0.4), value: isLocked)
                
                Button(action: {
                    showingCamera = true
                    
                }) {
                    Label("Abrir Câmera", systemImage: "camera.fill")
                        .bold()
                        .font(.title2)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(LinearGradient(colors: [.blue, .indigo], startPoint: .top, endPoint: .bottom))
                        .clipShape(Capsule())
                        .shadow(color: Color.blue.opacity(0.4), radius: 8, y: 4)
                }
                .opacity(animacaoDeEntrada ? 1 : 0)
                .offset(y: animacaoDeEntrada ? 0 : 30)
                .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.2), value: animacaoDeEntrada)
                
                Spacer()
                
                VStack {
                    Slider(value: $nivelDeLixo, in: 0...1)
                    Text("Arraste para simular o nível do lixo")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
        }
        .fullScreenCover(isPresented: $showingCamera) {
            Camera(viewModel: viewModel, lixeira: lixeira)
                .ignoresSafeArea()
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                animacaoDeEntrada = true
            }
        }
    }
}
