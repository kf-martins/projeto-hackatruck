//
//  PinkTab.swift
//  Desafio3
//
//  Created by Turma01-26 on 08/08/25.
//
import SwiftUI

struct BlueTab : View {
    var body: some View {
        ZStack {
            Color(.blue)
                .frame(width: .infinity, height: .infinity)
                .ignoresSafeArea()
            
        Circle()
            .fill(Color.black)
            .mask {
                Rectangle()
                    .overlay {
                        Image(systemName: "paintbrush.pointed")
                            .resizable()
                            .scaledToFit()
                            .padding(60)
                            .blendMode(.destinationOut)
                }
            }
            .padding(40)
        }
    }
}

#Preview {
    BlueTab()
}
