//
//  PinkTab.swift
//  Desafio3
//
//  Created by Turma01-26 on 08/08/25.
//
import SwiftUI

struct GrayTab : View {
    var body: some View {
        ZStack {
            Color(.gray)
                .frame(width: .infinity, height: .infinity)
                .ignoresSafeArea()
            
        Circle()
            .fill(Color.black)
            .mask {
                Rectangle()
                    .overlay {
                        Image(systemName: "paintpalette")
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
