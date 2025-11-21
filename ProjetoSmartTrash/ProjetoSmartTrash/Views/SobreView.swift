//
//  SobreView.swift
//  ProjetoSmartTrash
//
//  Created by Turma01-17 on 07/10/25.
//
import SwiftUI

struct SobreView: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.black, Color(.verdeuel)]),
                           startPoint: .top,
                           endPoint: .bottom)
            .edgesIgnoringSafeArea(.all)
            ScrollView {
                
                VStack {
                    Text("SmarTrash")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color(.verdeuel))
                        .padding(.bottom, 25)
                        .padding(.vertical,-25)
                    
                    Image("sobre")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 300, height: 300)
                        .clipped()
                        .padding(.vertical, 25)
                    
                    Text("Fundadores: Fabrício, Fernando, Lorenzo, Kaua e Thierry")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .padding(.bottom, 10)
                    
                    Text("Nossa missão é transformar a gestão de resíduos urbanos através da tecnologia, resolvendo um problema comum em nossas cidades: o lixo espalhado por animais em calçadas. Essa situação não só compromete a limpeza e a estética urbana, mas também representa um risco à saúde pública e expõe a ineficiência de um sistema de coleta baseado em rotas fixas, que desperdiça combustível e tempo ao passar por lixeiras quase vazias.")
                        .font(.caption)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                    
                    Text("Para enfrentar esses desafios de forma integrada, o projeto Smart Trash introduz uma lixeira inteligente equipada com uma câmera e Inteligência Artificial. Em tempo real, nosso sistema é capaz de identificar a aproximação de animais, acionando um mecanismo de proteção que impede o acesso ao lixo e mantém as ruas limpas. Ao mesmo tempo, sensores internos monitoram constantemente o nível de preenchimento de cada unidade, enviando dados precisos para uma central de controle.")
                        .font(.caption)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                    
                    Text("Essa inovação culmina em nossa plataforma de Gestão Conectada, onde todas as lixeiras são exibidas em um mapa interativo. O sistema analisa os dados de preenchimento para gerar rotas de coleta dinâmicas e otimizadas, direcionando as equipes apenas aos locais que realmente necessitam de serviço. Ao substituir o modelo tradicional e ineficiente por uma operação ágil e baseada em dados, o Smart Trash não apenas economiza recursos, mas efetivamente pavimenta o caminho para cidades mais limpas, seguras e eficientes para todos.")
                        .font(.caption)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    SobreView()
}
