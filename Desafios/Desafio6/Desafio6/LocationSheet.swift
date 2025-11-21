//
//  LocationSheet.swift
//  Desafio6
//
//  Created by Turma01-26 on 16/09/25.
//

import Foundation
import SwiftUI

struct LocationSheet: View {
    
    let location: Location
    
    var body: some View {
        ZStack {
            Color.gray
                .opacity(0.8)
                .ignoresSafeArea()
            
            VStack {
                AsyncImage(url: URL(string: location.image)) { image in image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .padding(.vertical, 30)
                        .padding(.horizontal, 30)
                } placeholder: {
                    ProgressView()
                        .tint(.white)
                }
                .frame(height: 200)
                .clipped()
                .border(Color.white, width: 1)
                .padding(.top, 30)
                
                Text(location.name)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                    .padding()
                
                Text(location.desc)
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color(red: 0.2, green: 0.2, blue: 0.2))
                
                Spacer()
                
            }.padding(.horizontal, 30)
            
        }
    }
}

#Preview {
    LocationSheet(location: Location(
        name: "Cristo Redentor",
        image: "https://grupocataratas.com/wp-content/uploads/2023/04/Copia-de-Copia-de-DJI_0031-scaled.jpg",
        desc: "Estátua art déco de Jesus Cristo no Rio de Janeiro, localizada no topo do morro do Corcovado. É uma das Sete Maravilhas do Mundo Moderno.",
        long: -43.2105,
        lat: -22.9519
    ))
}
