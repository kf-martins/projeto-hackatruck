//
//  ContentView.swift
//  Desafio5
//
//  Created by Turma01-26 on 11/08/25.
//

import SwiftUI

struct SongView: View {
    
    private let backgroundGradient = Gradient(colors: [.mint, .cyan, .blue, .black, .black, .black, .black])
    
    var song: Song
    
    @State private var isPlaying: Bool = false
    
    var body: some View {
            ZStack {
                LinearGradient(gradient: backgroundGradient, startPoint: UnitPoint.top, endPoint: UnitPoint.bottom)
                    .ignoresSafeArea()
                    
                VStack (spacing: 8) {
                    
                    Spacer()
                    
                    AsyncImage(url: URL(string: song.image)) {
                        image in image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 250, height: 250, alignment: .center)
                            .clipped()
                    } placeholder: {
                        ProgressView()
                            .tint(.white)
                    }
                    .padding(.top, 30)
                    
                    Text(song.name)
                        .foregroundStyle(.white)
                        .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                        .bold()
                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .center)
                        .padding(.top, 10)

                    Text(song.artist)
                        .foregroundStyle(.white)
                        .bold()
                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .center)
                    
                    Spacer()
                    
                    HStack {
                        Spacer()
                        Image(systemName: "shuffle")
                            .foregroundStyle(.white)
                            .font(.system(size: 36))
                        Image(systemName: "backward.end.fill")
                            .foregroundStyle(.white)
                            .font(.system(size: 36))
                        Spacer()
                        
                        ZStack {
                            if isPlaying {
                                Image(systemName: "pause.fill")
                                    .foregroundStyle(.white)
                                    .transition(.scale.combined(with: .opacity))
                            } else {
                                Image(systemName: "play.fill")
                                    .foregroundColor(.white)
                                    .transition(.scale.combined(with: .opacity))
                            }
                        }
                        .font(.system(size: 52))
                        .onTapGesture {
                            withAnimation(.spring()) {
                                isPlaying.toggle()
                            }
                        }
                        
                        
                        Spacer()
                        Image(systemName: "forward.end.fill")
                            .foregroundStyle(.white)
                            .font(.system(size: 36))
                        Image(systemName: "repeat")
                            .foregroundStyle(.white)
                            .font(.system(size: 36))
                        Spacer()
                    }
                    
                    Spacer()
                }
            }
            .tint(.white)
    }
}

#Preview {
    SongView(song: Song(id: 1, name: "Bohemian Rhapsody", artist: "Queen",
                        image: "https://m.media-amazon.com/images/I/91smCNRH5LL._UF894,1000_QL80_.jpg"))
}
