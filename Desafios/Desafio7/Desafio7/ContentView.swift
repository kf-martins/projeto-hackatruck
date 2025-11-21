//
//  ContentView.swift
//  Desafio7
//
//  Created by Turma01-26 on 17/09/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ViewModel()
    
    @State private var selectedId: String?
    @State private var showingSheet: Bool = false
    
    var body: some View {
        ZStack {
            Image("backgroundImage")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .colorMultiply(.darkRed)
            
            VStack {
                Image("hogwartsLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 200, alignment: .top)
                    .padding()
                
                ScrollView {
                    ForEach(viewModel.personagens) { personagem in
                        
                        HStack {
                            VStack {
                                AsyncImage(url: URL(string: personagem.image!)) { image in image
                                        .resizable()
                                        .scaledToFit()
                                        .clipShape(Circle())
                                    
                                } placeholder: {
                                    ProgressView()
                                        .tint(.white)
                                }
                                .frame(width: 100, height: 100)
        
                            }
                            
                            Text(personagem.name!)
                                .font(.title3)
                                .bold()
                                .foregroundStyle(.white)
                            
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 26)
                        .onTapGesture {
                            selectedId = personagem.id
                            
                            if let id = selectedId {
                                    viewModel.fetchPersonagem(id: id) {
                                        showingSheet = true
                                    }
                                }
                        }
                        
                        Divider()
                            .frame(height: 1)
                            .overlay(.white)
                            .opacity(0.5)
                    }
                    
                }
                .background(.darkRed)
                .opacity(0.9)
            }
        }.onAppear() {
            viewModel.fetch()
        }
        .sheet(isPresented: $showingSheet) {
            if let id = selectedId {
                SheetView(personagem: viewModel.personagem!)
                
            }
        }
    }
}

#Preview {
    ContentView()
}
