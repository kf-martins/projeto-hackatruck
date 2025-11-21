import SwiftUI

struct D3View: View {
    
    @State private var name: String = ""
    @State private var showingAlert: Bool = false
    @State private var isFloating: Bool = false
    
    var body: some View {
        ZStack {
            Image("hackatruck")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .opacity(0.3)
                .blur(radius: /*@START_MENU_TOKEN@*/3.0/*@END_MENU_TOKEN@*/)
            
            VStack {
                Text("Bem vindo, \(name)")
                    .font(.largeTitle)
                    .bold()
                
                TextField("Insira seu nome", text: $name)
                    .multilineTextAlignment(.center)
                    .frame(width: 360)
                
                Divider()
                Spacer()
                
                Image("logohackatruck")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300)
                    .shadow(radius: 8, y: 12)
                    .offset(y: isFloating ? -15 : 0)
                    .onAppear {
                        Timer.scheduledTimer(withTimeInterval: 2.2, repeats: true) { _ in
                            withAnimation(.easeInOut(duration: 2.0)) {
                                isFloating.toggle()
                            }
                        }
                    }
                
                Spacer()
                
                Button("Entrar") {
                     showingAlert = true
                }
                .alert("ALERTA !", isPresented:$showingAlert) {
                    Button("Vamos lá!", role: ButtonRole.cancel) {
                    }
                } message: {
                    Text("Você irá iniciar o desafio da aula agora")
                }
            }
            .padding()
        }
    }
}

#Preview {
    D3View()
}
