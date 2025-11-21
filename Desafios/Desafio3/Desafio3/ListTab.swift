//
//  ListTab.swift
//  Desafio3
//
//  Created by Turma01-26 on 08/08/25.
//
import SwiftUI

struct ListTab : View {
    
    let items = ["paintbrush", "paintbrush.pointed", "paintpalette"]
    
    var body: some View {
        ZStack {
            Color(.cinzaclaro)
                .frame(width: .infinity, height: .infinity)
                .ignoresSafeArea()
            
            VStack {
                Text("Lista").font(.largeTitle).bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                Divider()
                
                ForEach(items, id: \.self) { item in
                    ListItems(label: "Item", systemIcon: item)
                        .padding(.horizontal, 10)
                }
                Spacer()
            }
        }
    }
    
    func ListItems(label: String, systemIcon: String) -> some View {
        HStack {
            Text(label)
            Spacer()
            Image(systemName: systemIcon)
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10.0))
    }
}

#Preview {
    ListTab()
}
