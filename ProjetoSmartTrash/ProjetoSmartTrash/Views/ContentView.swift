//
//  ContentView.swift
//  ProjetoSmartTrash
//
//  Created by Turma01-17 on 07/10/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @StateObject private var trashViewModel = LixeiraViewModel()
    @State private var lixeiraSelecionada: LixeiraModel?

    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -23.3253, longitude: -51.19997),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    var body: some View {
        NavigationStack{
            ZStack{
                
                Map(initialPosition: .region(region)) {
                    
                    ForEach(trashViewModel.lix) { lixeira in
                        
                        Annotation(lixeira.nome, coordinate: lixeira.coordinate) {
                            
                            VStack {
                                Image(systemName: "trash.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.accentColor)
                            }
                            .onTapGesture {
                                self.lixeiraSelecionada = lixeira
                            }
                        }
                    }
                }
                .edgesIgnoringSafeArea(.all)
                .onAppear {
                    trashViewModel.fetch()
                }
                .sheet(item: $lixeiraSelecionada) { lixeira in
                    
                    LixeiraDetailView(lixeira: lixeira, viewModel: trashViewModel)
                }
            }
            
            .navigationTitle("Mapa de Lixeiras")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SobreView()) {
                        Image(systemName: "info.circle")
                            .font(.title2)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
