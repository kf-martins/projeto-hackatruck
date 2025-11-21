//
//  Modo1.swift
//  Desafio4
//
//  Created by Turma01-26 on 08/08/25.
//

import SwiftUI

struct Modo1 : View {
    
    @State var firstName: String
    @State var lastName: String
    
    var body : some View {
        ZStack {
            Color.azulescuro
                .frame(width: .infinity, height: .infinity)
                .ignoresSafeArea()
            
            VStack {
                
                Text("Modo 1")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                    .padding()
            
                Spacer()
                
                Text("Nome: \(firstName) \nSobrenome: \(lastName) ")
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 60)
                    .background(Color.pink)
                    .clipShape(RoundedRectangle(cornerRadius: 15.0))
                    .padding(.horizontal, 30)
                
                Spacer()
            }
        }
        
        
    }
}
