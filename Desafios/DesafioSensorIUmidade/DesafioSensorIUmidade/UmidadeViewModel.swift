//
//  UmidadeViewModel.swift
//  DesafioSensorIUmidade
//
//  Created by Turma01-26 on 26/09/25.
//

import Foundation
import Combine

struct Umidade: Decodable {
    let _id: String
    let umidade: String
}

class UmidadeViewModel: ObservableObject {
    
    @Published var ultimaLeitura: Umidade?
    @Published var mensagemDeErro: String?
    @Published var estaBuscando: Bool = false
    
    private var timer: AnyCancellable?
    private let urlString = "http://192.168.128.23:1880/get_umidade"

    init() {
        iniciarBuscaAutomatica()
    }
    
    deinit {
        timer?.cancel()
    }
    
    func iniciarBuscaAutomatica() {
        buscarUltimaLeitura()
        
        timer = Timer.publish(every: 5, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                print("Timer disparado. Buscando nova leitura de umidade...")
                self?.buscarUltimaLeitura()
            }
    }
    
    func buscarUltimaLeitura() {
        self.estaBuscando = true
        
        guard let url = URL(string: urlString) else {
            self.mensagemDeErro = "URL inválida."
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    self.mensagemDeErro = "Erro de conexão: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else {
                    self.mensagemDeErro = "Nenhum dado recebido do servidor."
                    return
                }
                
                do {
                    let leituras = try JSONDecoder().decode([Umidade].self, from: data)
                    
                    if let ultima = leituras.last {
                        self.ultimaLeitura = ultima
                        self.mensagemDeErro = nil
                        
                        self.estaBuscando = false
                        
                    } else {
                        self.mensagemDeErro = "O servidor não retornou nenhum registro de umidade."
                    }
                    
                } catch {
                    self.mensagemDeErro = "Erro ao decodificar os dados: \(error.localizedDescription)"
                    print("Erro de decodificação: \(error)")
                }
            }
        }.resume()
    }
}

