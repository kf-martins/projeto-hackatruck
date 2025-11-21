//
//  Modo2Volte.swift
//  Desafio4
//
//  Created by Turma01-26 on 08/08/25.
//


import SwiftUI

struct Modo2Volte : View {
    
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
                    
                    Text("Volte, \(name)!!")
                        .font(.title3)
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .offset(y: -8)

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
