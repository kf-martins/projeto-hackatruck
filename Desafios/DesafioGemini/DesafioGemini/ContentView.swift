import SwiftUI
import GoogleGenerativeAI
import AVFoundation

struct ContentView: View {
    let model = GenerativeModel(name: "gemini-2.5-flash", apiKey: APIKey.default)
    
    let synthesizer = AVSpeechSynthesizer()
    
    @State private var mute: Bool = true
    
    @State private var textInput: String = ""
    @State private var response: String = "How can I help you?"
    @State private var isLoading: Bool = false
    
    @State private var startPoint = UnitPoint(x: 0, y: 0)
    @State private var endPoint = UnitPoint(x: 0.2, y: 0.8)

    func send() {
        isLoading = true
        response = ""
        
        Task {
            do {
                let taskResponse = try await model.generateContent(textInput)
                guard let text = taskResponse.text else {
                    response = "Sorry, I couldn't process that."
                    return
                }
                
                textInput = ""
                response = text
                
            } catch {
                response = "Something went wrong! \(error.localizedDescription)"
            }
            isLoading = false
        }
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, .purple.opacity(0.9), .cyan],
                startPoint: startPoint,
                endPoint: endPoint
            )
            .ignoresSafeArea()
            
            VStack {
                ScrollView {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        Text(response)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .onAppear() {
                                if !mute {
                                    
                                    let utterance = AVSpeechUtterance(string: response)
                                    utterance.voice = AVSpeechSynthesisVoice(language: "pt-BR")
                                    utterance.rate = 0.5
                                    synthesizer.speak(utterance)
                                    
                                }
                                
                            }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                HStack {
                    TextField("Insira um texto...", text: $textInput)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(send)
                    
                    Button {
                        send()
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title)
                    }
                    .tint(.white)
                    .disabled(textInput.isEmpty || isLoading)
                    
                    Button {
                        mute.toggle()
                    } label: {
                        var icon = mute ? "mic.slash.circle.fill" : "mic.circle.fill"
                        Image(systemName: icon)
                            .font(.title)
                    }
                    .tint(.white)
                }
                
            }
            .padding()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 10).repeatForever(autoreverses: true)) {
                startPoint = UnitPoint(x: 1, y: 1)
                endPoint = UnitPoint(x: 0, y: 0)
            }
        }
    }
}

#Preview {
    ContentView()
}
