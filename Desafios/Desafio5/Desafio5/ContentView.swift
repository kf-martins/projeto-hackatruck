//
//  ContentView.swift
//  Desafio5
//
//  Created by Turma01-26 on 11/08/25.
//

import SwiftUI

struct Song : Identifiable {
    var id: Int
    var name: String
    var artist: String
    var image: String
}

struct Album : Identifiable {
    var id: Int
    var name: String
    var image: String
}

struct ContentView: View {
    
    private let backgroundGradient = Gradient(colors: [.mint, .cyan, .blue, .black, .black, .black, .black])
    
    private let hackalogo = "https://www.itaipuparquetec.org.br/wp-content/uploads/2024/02/HACKATRUCK_22022024-2-scaled.jpg"
    
    private var albuns: [Album] = [
        Album(id: 1, name: "Venngage", image: "https://cdn.venngage.com/template/thumbnail/full/bf008bfe-9bf6-4511-b795-e86f070bfff5.webp"),
        Album(id: 2, name: "Clube da Esquina", image: "https://m.media-amazon.com/images/I/81-Q4-1G7lL._SY200_QL15_.jpg"),
        Album(id: 3, name: "Rabo de Saida", image: "https://cdn-images.dzcdn.net/images/cover/3212eb3c4eadcac776c2b0934ef5bf8c/1900x1900-000000-81-0-0.jpg")
    ]
    
    private var songs: [Song] = [
             Song(id: 1, name: "In The End", artist: "Linkin Park", image: "https://upload.wikimedia.org/wikipedia/pt/5/52/Linkin_in_the_end_single_cover.png"),
             Song(id: 2, name: "Blinding Lights", artist: "The Weeknd", image: "https://upload.wikimedia.org/wikipedia/pt/a/a3/Capa_de_Blinding_Lights.png"),
             Song(id: 3, name: "Bohemian Rhapsody", artist: "Queen", image: "https://m.media-amazon.com/images/I/6115oSDqoCL._AC_SY879_.jpg"),
             Song(id: 4, name: "Shape of You", artist: "Ed Sheeran", image: "https://i.discogs.com/nmrQaIM9u7RXlNnEsKwbtx-JSeXSEAHtRtDKeEOpsDI/rs:fit/g:sm/q:90/h:527/w:600/czM6Ly9kaXNjb2dz/LWRhdGFiYXNlLWlt/YWdlcy9SLTk4ODI5/ODItMTU2OTc2OTY2/NS02NTk3LmpwZWc.jpeg"),
             Song(id: 5, name: "Smells Like Teen Spirit", artist: "Nirvana", image: "https://img2.migalhas.com.br/_MEDPROC_/https__img.migalhas.com.br__SL__gf_base__SL__empresas__SL__MIGA__SL__imagens__SL__2022__SL__01__SL__04__SL__56c5333d-e60d-41b3-a635-cbaa6bd54487.jpg._PROC_CP65.jpg"),
             Song(id: 6, name: "Billie Jean", artist: "Michael Jackson", image: "https://d1o6h00a1h5k7q.cloudfront.net/imagens/img_g/19472/9111146.jpg"),
             Song(id: 7, name: "Bad Guy", artist: "Billie Eilish", image: "https://conteudo.imguol.com.br/c/entretenimento/f4/2019/03/29/billie-eilish-no-clipe-bad-guys-1553882327820_v2_1170x540.png"),
             Song(id: 8, name: "Imagine", artist: "John Lennon", image: "https://mundovinyl.com.br/wp-content/uploads/2024/02/image-21.jpeg.webp"),
             Song(id: 9, name: "Imaturo", artist: "Jão", image: "https://upload.wikimedia.org/wikipedia/pt/9/95/Imaturo_-_J%C3%A3o.png"),
             Song(id: 10, name: "HUMBLE.", artist: "Kendrick Lamar", image: "https://monkeybuzz.com.br/wp-content/uploads/2017/03/kendrick-art.jpg")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(gradient: backgroundGradient, startPoint: UnitPoint.top, endPoint: UnitPoint.bottom)
                    .ignoresSafeArea()
                
                ScrollView {
                    
                VStack (spacing: 8) {
                    
                    AsyncImage(url: URL(string: hackalogo)) {
                        image in image
                            .resizable()
                            .scaledToFill()
                            .offset(x: 25)
                            .frame(width: 250, height: 250, alignment: .center)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/))
                    } placeholder: {
                        ProgressView()
                            .tint(.white)
                    }
                    .padding(.top, 30)
                    
                    Text("Hacka FM")
                        .foregroundStyle(.white)
                        .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                        .bold()
                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .leading)
                        .padding(.horizontal, 10)
                        .padding(.top, 10)
                    
                    HStack {
                        AsyncImage(url: URL(string: hackalogo)) {
                            image in image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 30, height: 30, alignment: .center)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 5.0))
                        } placeholder: {
                            ProgressView()
                                .tint(.white)
                        }
                        
                        Text("HackaSong")
                            .foregroundStyle(.white)
                            .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .leading)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 16)
                    
                    ForEach(songs) { song in
                        NavigationLink (destination: SongView(song: song)) {
                            HStack (spacing: 12) {
                                AsyncImage(url: URL(string: song.image)) {
                                    image in image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 30, height: 30, alignment: .center)
                                        .clipped()
                                } placeholder: {
                                    ProgressView()
                                        .tint(.white)
                                }
                                
                                VStack {
                                    Text(song.name)
                                        .foregroundStyle(.white)
                                        .font(.title3)
                                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .leading)
                                    Text(song.artist)
                                        .foregroundStyle(.white)
                                        .font(.caption)
                                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .leading)
                                }
                                
                                Spacer()
                                
                                Image(systemName: "ellipsis")
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/)
                            .padding(.horizontal, 10)
                        }
                        
                    }
                    
                    Text("Sugeridos")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, 16)
                        .padding(.horizontal, 10)
                    ScrollView(.horizontal) {
                        HStack (spacing: 12) {
                            ForEach(albuns) { albun in
                                    VStack {
                                    AsyncImage(url: URL(string: albun.image)) {
                                        image in image
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 200, height: 200, alignment: .center)
                                            .clipShape(RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/))
                                            .clipped()
                                    } placeholder: {
                                        ProgressView()
                                            .tint(.white)
                                            .frame(width: 200, height: 200, alignment: .center)
                                            .background(.gray)
                                            .clipShape(RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/))
                                    }
                                        
                                    Text(albun.name)
                                        .foregroundStyle(.white)
                                        .font(.title3)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 10)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
