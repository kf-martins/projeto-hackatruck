//
//  ContentView.swift
//  Desafio3
//
//  Created by Turma01-26 on 08/08/25.
//

import SwiftUI

struct MainView: View {
    
    init() {
        let appearance = UITabBarAppearance()

        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.white
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
                
            PinkTab().tabItem {
                Label("Rosa", systemImage: "paintbrush")
            }
            BlueTab().tabItem {
                Label("Azul", systemImage: "paintbrush.pointed")
            }
            GrayTab().tabItem {
                Label("Cinza", systemImage: "paintpalette")
            }
            ListTab().tabItem {
                Label("Lista", systemImage: "list.bullet")
            }
        }
        
    }
}



#Preview {
    MainView()
}
