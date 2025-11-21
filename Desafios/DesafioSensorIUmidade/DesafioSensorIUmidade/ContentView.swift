//
//  ContentView.swift
//  DesafioSensorIUmidade
//
//  Created by Turma01-26 on 26/09/25.
//
import SwiftUI


struct ContentView: View {
    
    @StateObject private var viewModel = UmidadeViewModel()
    @State private var dadosJaForamCarregados = false
    
    private var umidadeValorDouble: Double {
        Double(viewModel.ultimaLeitura?.umidade ?? "0.0") ?? 0.0
    }
    
    var body: some View {
        ZStack {
            Color(UIColor.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Monitor de Umidade")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top)

                Spacer()
                
                if dadosJaForamCarregados {
                    VStack {
                        Text("Umidade Atual")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text("\(umidadeValorDouble, specifier: "%.1f")%")
                            .font(.system(size: 80, weight: .bold, design: .rounded))
                            .foregroundColor(.blue)
                    }
                } else {
                    ProgressView("Buscando dados...")
                        .scaleEffect(1.2)
                }
                
                Spacer()
                
                if dadosJaForamCarregados && viewModel.estaBuscando {
                    ProgressView("Buscando dados...")
                }

                if let erro = viewModel.mensagemDeErro {
                    Text(erro)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                } else {
                    Text("Atualizando a cada 5 segundos...")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .padding(.bottom)
                }
            }
            .padding()
            .onReceive(viewModel.$ultimaLeitura) { leitura in
                if leitura != nil {
                    dadosJaForamCarregados = true
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
