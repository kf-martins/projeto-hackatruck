//
//  ContentView.swift
//  Desafio2
//
//  Created by Turma01-26 on 07/08/25.
//

import SwiftUI

struct ContentView: View {
    
    private var backgroundColors: [Color] = [.gray, .verdeclaro, .azulclaro, .laranjaclaro, .vermelhoclaro, .amareloclaro]
    private var animals: [String] = ["none" ,"tartaruga", "elefante", "avestruz", "leão", "guepardo"]
    
    @State private var index: Int = 0;
    
    @State private var km: Double = 0.0
    @State private var h: Double = 0.0
    
    @State private var vel: Double = 0.0
    
    @State private var icon: String = "none"
    
    func calcVel() {
        vel = h == 0 ? 0.0 : km/h
    }
    
    func animalChange() {
        switch (vel) {
        case 0.01 ..< 10:
            index = 1
        case 10 ..< 30:
            index = 2
        case 30 ..< 70:
            index = 3
        case 70 ..< 90:
            index = 4
        case 90 ..< 130:
            index = 5
        default:
            index = 0
        }
    }
    
    var body: some View {
        ZStack {
            Color(backgroundColors[index])
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            
            VStack {
                VStack (spacing: 6) {
                    Text("Digite a distância (km):")
                    TextField("0", value: $km, format: .number)
                        .multilineTextAlignment(.center)
                        .background(Color.white)
                        .cornerRadius(10.0)
                    
                    Text("Digite o tempo (h):")
                    TextField("0", value: $h, format: .number)
                        .multilineTextAlignment(.center)
                        .background()
                        .cornerRadius(10.0)
                    
                    Button {
                        calcVel()
                        animalChange()
                    } label: {
                        Text("Calcular")
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(.amareloclaro)
                    }
                    .padding(.vertical, 10)
                    .background(Color.black)
                    .cornerRadius(10.0)
                    .padding(.horizontal, 40)
                    
                }.padding(.bottom).padding(.horizontal, 80)
                
                Spacer()
                
                Text("\(vel, specifier: "%.2f") km/h").font(.largeTitle).bold()
                
                Spacer()
                
                Image(animals[index])
                    .resizable()
                    .aspectRatio(contentMode: /*@START_MENU_TOKEN@*/.fill/*@END_MENU_TOKEN@*/)
                    .frame(width: 200, height: 200)
                    .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
                
                Spacer()
                
                HStack {
                    VStack {
                        Text(animals[1].uppercased())
                        Text(animals[2].uppercased())
                        Text(animals[3].uppercased())
                        Text(animals[4].uppercased())
                        Text(animals[5].uppercased())
                    }
                    VStack {
                        Text("(0 - 9.9km/h)")
                        Text("(10 - 29.9km/h)")
                        Text("(30 - 69.9km/h)")
                        Text("(70- 89.9km/h)")
                        Text("(90 - 130km/h)")
                    }
                    VStack {
                        Circle().fill(backgroundColors[1]).frame(width: 14)
                        Circle().fill(backgroundColors[2]).frame(width: 14)
                        Circle().fill(backgroundColors[3]).frame(width: 14)
                        Circle().fill(backgroundColors[4]).frame(width: 14)
                        Circle().fill(backgroundColors[5]).frame(width: 14)
                    }
                    
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 12)
                .background(Color.black)
                .foregroundColor(.white)
                .cornerRadius(10.0)
            }
        }
    }
}

#Preview {
    ContentView()
}
