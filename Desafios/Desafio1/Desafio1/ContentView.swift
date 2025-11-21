//
//  ContentView.swift
//  Desafio1
//
//  Created by Turma01-26 on 06/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            HStack (alignment: .top) {
                Rectangle().fill(.red).frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
                Spacer()
                Rectangle().fill(.blue).frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
            }
            Spacer()
            HStack () {
                Rectangle().fill(.green).frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
                Spacer()
                Rectangle().fill(.yellow).frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
