//
//  ContentView.swift
//  Desafio6
//
//  Created by Turma01-26 on 16/09/25.
//
import SwiftUI
import MapKit

struct Location: Hashable {
    let name: String
    let image: String
    let desc: String
    let long: Double
    let lat: Double
}

struct ContentView: View {
    
    @State private var showingSheet = false
    
    let locais: [Location] = [
        Location(
            name: "Grande Muralha da China",
            image: "https://upload.wikimedia.org/wikipedia/commons/6/6f/The_Great_Wall_of_China_at_Jinshanling.jpg",
            desc: "Série de fortificações feitas de pedra, tijolo e outros materiais, construída ao longo de séculos para proteger o império chinês.",
            long: 116.5704,
            lat: 40.4319
        ),
        Location(
            name: "Petra",
            image: "https://portaledicase.com/wp-content/uploads/2024/04/petrajordania-1024x683.jpg",
            desc: "Famosa cidade arqueológica na Jordânia, conhecida por sua arquitetura esculpida diretamente na rocha de arenito rosa.",
            long: 35.4444,
            lat: 30.3285
        ),
        Location(
            name: "Machu Picchu",
            image: "https://upload.wikimedia.org/wikipedia/commons/thumb/b/bb/Machu_Picchu%2C_2023_%28012%29.jpg/1200px-Machu_Picchu%2C_2023_%28012%29.jpg",
            desc: "Uma cidadela inca do século XV situada numa montanha nos Andes do Peru. Famosa por suas sofisticadas muralhas de pedra.",
            long: -72.5450,
            lat: -13.1631
        ),
        Location(
            name: "Chichén Itzá",
            image: "https://www.chichenitza.com/public/assets/img/ruins/chichen-itza-ruins.jpg",
            desc: "Complexo de ruínas maias no México. Uma enorme pirâmide de degraus, conhecida como El Castillo, domina a cidade antiga.",
            long: -88.5678,
            lat: 20.6843
        ),
        Location(
            name: "Coliseu",
            image: "https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/Colosseo_2020.jpg/1200px-Colosseo_2020.jpg",
            desc: "Um anfiteatro oval no centro da cidade de Roma, Itália. O maior anfiteatro antigo já construído e um símbolo do Império Romano.",
            long: 12.4922,
            lat: 41.8902
        ),
        Location(
            name: "Taj Mahal",
            image: "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1f/Taj_Mahal_N-UP-A28-a.jpg/1200px-Taj_Mahal_N-UP-A28-a.jpg",
            desc: "Mausoléu de mármore branco-marfim na margem sul do rio Yamuna em Agra, Índia. Encomendado pelo imperador Shah Jahan.",
            long: 78.0421,
            lat: 27.1751
        ),
        Location(
            name: "Cristo Redentor",
            image: "https://grupocataratas.com/wp-content/uploads/2023/04/Copia-de-Copia-de-DJI_0031-scaled.jpg",
            desc: "Estátua art déco de Jesus Cristo no Rio de Janeiro, localizada no topo do morro do Corcovado. É uma das Sete Maravilhas do Mundo Moderno.",
            long: -43.2105,
            lat: -22.9519
        )
    ]
    
    @State private var selectedLocal: Location?
    
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: -14.2350, longitude: -51.9253),
            span: MKCoordinateSpan(latitudeDelta: 50, longitudeDelta: 50))
    )
    
    var body: some View {
        ZStack {
            Map(position: $position) {
                ForEach(locais, id:\.self) { annotation in
                    Annotation(annotation.name, coordinate: CLLocationCoordinate2D(latitude: annotation.lat, longitude: annotation.long)) {
                        Button {
                            showingSheet.toggle()
                            selectedLocal = annotation
                            
                        } label: {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundColor(.black)
                                .font(.title)
                        }
                    }
                }
            }
            .ignoresSafeArea()
            .sheet(isPresented: $showingSheet, content: {
                if let location = selectedLocal {
                    LocationSheet(location: location)
                }
            })
            
            VStack {
                Picker("Selecione um local", selection: $selectedLocal) {
                    ForEach(locais, id:\.self) {local in
                        Text(local.name)
                            .tag(local as Location?)
                            .font(.title)
                            .bold()
                    }
                }
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity, alignment: .center)
                .background(.white)
                .tint(.black)
                .clipShape(RoundedRectangle(cornerRadius: 12.0))
                .padding(.horizontal, 50)
                .padding(.vertical, 20)
                .opacity(0.6)
                .onChange(of: selectedLocal) {
                    if let selectedLocal {
                        withAnimation {
                            position = .region(
                                MKCoordinateRegion(
                                    center: CLLocationCoordinate2D(latitude: selectedLocal.lat, longitude: selectedLocal.long),
                                    span: MKCoordinateSpan(latitudeDelta: 70, longitudeDelta: 70)
                                )
                            )
                        }
                    }
                }
                
                Spacer()
                
                Text("Maravilhas do mundo")
                    .padding(.vertical, 16)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(.white)
                    .tint(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 12.0))
                    .padding(.horizontal, 50)
                    .padding(.vertical, 20)
                    .opacity(0.6)
                
            }
        }
    }
}

#Preview {
    ContentView()
}
