//
//  ContentView.swift
//  Desafio4
//
//  Created by Turma01-26 on 08/08/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var name: String = ""
    
    @State private var sNames: [String] = []
    
    @State private var showingSheet: Bool = false
    
    
    func processarNome() {
        let nomeLimpo = name.trimmingCharacters(in: .whitespacesAndNewlines)
        self.sNames = nomeLimpo.components(separatedBy: " ")
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.azulescuro
                    .frame(width: .infinity, height: .infinity)
                    .ignoresSafeArea()
                
                VStack (spacing: 12) {
                    Image("hackalogo")
                        .resizable()
                        .scaledToFit()
                        .saturation(2)
                        .padding(.horizontal, 60)
                    
                    Spacer()
                    
                    NavigationLink(
                        destination: Modo1(
                            firstName: sNames.first ?? "N/A" ,
                            lastName: sNames.count > 1 ? sNames.dropFirst().joined(separator: " ") : "N/A" )) {
                        Text("Modo 1")
                            .bold()
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 20)
                            .background(Color.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 15.0))
                    }.padding(.horizontal, 60)
                    
                    NavigationLink(destination: Modo2(name: $name)) {
                        Text("Modo 2")
                            .bold()
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 20)
                            .background(Color.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 15.0))
                    }.padding(.horizontal, 60)
                    
                    Button("Modo 1") {
                        showingSheet.toggle()
                    }
                    .sheet(isPresented: $showingSheet) {
                        Modo1(
                            firstName: sNames.first ?? "N/A" ,
                            lastName: sNames.count > 1 ? sNames.dropFirst().joined(separator: " ") : "N/A" )
                    }
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color.pink)
                    .clipShape(RoundedRectangle(cornerRadius: 15.0))
                    .padding(.horizontal, 60)

                    Spacer()
                    
                }
            }
        }.onChange(of: name) {
            processarNome()
        }
    }
}

#Preview {
    ContentView()
}
