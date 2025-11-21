//
//  ContentView.swift
//  Desafio1
//
//  Created by Turma01-26 on 06/08/25.
//

import SwiftUI

struct D2View: View {
    var body: some View {
        HStack {
            Image("hackatruck")
                .resizable()
                .scaledToFit()
                .offset(x: 40)
                .frame(width: 200)
                .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
            
            VStack (spacing: 12) {
                Text("HackaTruck").foregroundStyle(.red)
                Text("77 Universidades").foregroundStyle(.blue)
                Text("5 regiões do Brasil").foregroundStyle(.yellow)
            }
        }
        .padding()
    }
}

#Preview {
    D2View()
}
