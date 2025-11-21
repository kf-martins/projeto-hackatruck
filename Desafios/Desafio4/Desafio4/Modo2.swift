//
//  Modo2.swift
//  Desafio4
//
//  Created by Turma01-26 on 08/08/25.
//

import SwiftUI

struct Modo2 : View {
    
    @Binding var name: String
    
    var body : some View {
        ZStack {
            Color.azulescuro
                .frame(width: .infinity, height: .infinity)
                .ignoresSafeArea()
            
            VStack {
                
                Text("Modo 2")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                    .padding()
            
                Spacer()
                
                VStack (spacing: 12) {
                    
                    TextField("Insira seu nome", text: $name)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)
                        .foregroundColor(.gray)
                    
                    Text("Bem vindo, \(name)")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .offset(y: -8)
                    
                    NavigationLink (destination: Modo2Volte(name: $name)) {
                        Text("Acessar Tela")
                    }
                    .padding(.vertical, 16)
                    .padding(.horizontal, 16)
                    .background(.blue)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12.0))
                    
                    
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(Color.pink)
                .clipShape(RoundedRectangle(cornerRadius: 15.0))
                .padding(.horizontal, 20)
                
                
                Spacer()
            }
        }
    }
}
