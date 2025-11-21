//
//  ViewModel.swift
//  Desafio7
//
//  Created by Turma01-26 on 17/09/25.
//

import Foundation

class ViewModel: ObservableObject {
    
    @Published var personagens: [HPModel] = []
    @Published var personagem: HaPo?
    
    func fetch() {
        guard let url = URL(string: "https://hp-api.onrender.com/api/characters/house/gryffindor") else { return }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            
            guard let data = data, error == nil else { return }
         
            do {
                let parsed = try JSONDecoder().decode([HPModel].self, from: data)
                
                DispatchQueue.main.async {
                    self?.personagens = parsed
                }
            }
            
            catch {
                print(error)
            }
        }
        task.resume()
    }
    
    func fetchPersonagem(id: String, completion: @escaping () -> Void) {
        guard let url = URL(string: "https://hp-api.onrender.com/api/character/\(id)") else { return }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            
            guard let data = data, error == nil else { return }
         
            do {
                let parsed = try JSONDecoder().decode([HaPo].self, from: data)
                
                DispatchQueue.main.async {
                    self?.personagem = parsed.first
                    completion()
                }
            }
            
            catch {
                print(error)
            }
        }
        task.resume()
        
        
    }
    
    
    
}
