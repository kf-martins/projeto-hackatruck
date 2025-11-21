//
//  ContentView.swift
//  DesafioIA
//
//  Created by Turma01-26 on 23/09/25.
//

import SwiftUI
import AVFoundation

struct ContentView: View {
    
    let synthesizer = AVSpeechSynthesizer()
    @State private var texto: String = ""
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                
                TextField("Insira uma pergunta", text: $texto)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom)
                
                Button {
                    let utterance = AVSpeechUtterance(string: texto)
                    utterance.voice = AVSpeechSynthesisVoice(language: "pt-PT")
                    utterance.rate = 0.5
                    synthesizer.speak(utterance)
                    
                } label: {
                    HStack {
                        Image(systemName: "mic.fill")
                        Text("Explain the question")
                    }
                }
                
                
                Spacer()
                
            }
        }
    }
}

#Preview {
    ContentView()
}
