//
//  SheetView.swift
//  Desafio7
//
//  Created by Turma01-26 on 17/09/25.
//

import SwiftUI

struct SheetView: View {
    
    let personagem: HaPo
    
    var body: some View {
        ZStack {
            Color.darkRed.ignoresSafeArea()
        
            ScrollView {
                VStack(spacing: 20) {
                    AsyncImage(url: URL(string: personagem.image ?? "")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 4))
                            .shadow(radius: 10)
                    } placeholder: {
                        ProgressView()
                            .tint(.white)
                            .frame(width: 200, height: 200)
                    }
                    
                    Text(personagem.name ?? "Unknown Name")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text("Played by: \(personagem.actor ?? "N/A")")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Divider().background(Color.white.opacity(0.5))
                    
                    VStack(alignment: .leading, spacing: 12) {
                        InfoRow(label: "House", value: personagem.house ?? "N/A")
                        InfoRow(label: "Species", value: personagem.species ?? "N/A")
                        InfoRow(label: "Ancestry", value: personagem.ancestry ?? "N/A")
                        InfoRow(label: "Patronus", value: personagem.patronus?.isEmpty ?? true ? "N/A" : personagem.patronus!)
                        
                        InfoRow(label: "Status", value: personagem.alive ?? true ? "Alive" : "Deceased")
                    }
                    .padding()
                    
                    Divider().background(Color.white.opacity(0.5))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Wand Details")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.bottom, 5)
                        
                        InfoRow(label: "Wood", value: personagem.wand.wood?.isEmpty ?? true ? "N/A" : personagem.wand.wood!)
                        InfoRow(label: "Core", value: personagem.wand.core?.isEmpty ?? true ? "N/A" : personagem.wand.core!)
                        
                        if let length = personagem.wand.length {
                            InfoRow(label: "Length", value: "\(length)\"")
                        } else {
                            InfoRow(label: "Length", value: "N/A")
                        }
                    }
                    .padding()
                }
                .padding()
            }
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .fontWeight(.bold)
                .foregroundColor(.white.opacity(0.7))
            Spacer()
            Text(value)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
        .font(.body)
    }
}

#Preview {
    SheetView(personagem: HaPo(
        id: "9e3f7ce4-b9a7-4244-b709-dae5c1f1d4a8",
        name: "Harry Potter",
        alternate_names: [],
        species: "Human",
        gender: "Male",
        house: "Gryffindor",
        dateOfBirth: "31-07-1980",
        yearOfBirth: 1980,
        wizard: true,
        ancestry: "Half-blood",
        eyeColour: "Green",
        hairColour: "Black",
        wand: Wand(wood: "Holly", core: "Phoenix Feather", length: 11),
        patronus: "Stag",
        hogwartsStudent: true,
        hogwartsStaff: false,
        actor: "Daniel Radcliffe",
        alternate_actors: [],
        alive: true,
        image: "https://ik.imagekit.io/hpapi/harry.jpg"
    ))
}
