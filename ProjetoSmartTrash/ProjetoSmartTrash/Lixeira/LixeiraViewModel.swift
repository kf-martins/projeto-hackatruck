//
//  Trash.swift
//  ProjetoSmartTrash
//
//  Created by Turma01-17 on 02/10/25.
//

import Foundation
class LixeiraViewModel: ObservableObject {
    
    private var urldb: String = "http://192.168.128.33:1880/"
    
    
    @Published var lix: [LixeiraModel] = []
    
    func fetch() {
        
        guard let url = URL(string: "\(urldb)getTrash") else {
            print("Algo deu errado no get")
            return
        }
        
        let task = URLSession.shared.dataTask(with: url){ [weak self] data, _, error in
            
            guard let data = data, error == nil else{
                print("Há um erro na db")
                return
            }
            do {
                
                let parsed = try JSONDecoder().decode([LixeiraModel].self, from: data)
                
                DispatchQueue.main.async {
                    self?.lix = parsed
                }
            }
            catch{
                print(error)
            }
            
        }
        task.resume()
    }
    
//    func update(lixeiraItem: LixeiraModel) {
//        
//        guard let url = URL(string: "\(urldb)updateTrash") else {
//            print("Algo deu errado no update")
//            return
//        }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "PUT"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//        
//        do {
//            let jsonData = try JSONEncoder().encode(lixeiraItem)
//            request.httpBody = jsonData
//        } catch {
//            print("Erro ao codificar o objeto em JSON: \(error)")
//            return
//        }
//        
//        let task = URLSession.shared.dataTask(with: request) { data, response, error in
//            if let error = error {
//                print("Erro na requisição de update: \(error)")
//                return
//            }
//            
//            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
//                print("Erro no servidor - Status Code: \((response as? HTTPURLResponse)?.statusCode ?? 0)")
//                return
//            }
//            
//            if let data = data {
//                
//                do {
//                    let serverResponse = try JSONDecoder().decode(ServerResponse.self, from: data)
//                    
//                    let newRev = serverResponse.result.rev
//
//
//                    DispatchQueue.main.async {
//                        if let index = self.lix.firstIndex(where: { $0.id == lixeiraItem.id }) {
//                            
//                            var itemTotalmenteAtualizado = lixeiraItem
//                            
//                            itemTotalmenteAtualizado.rev = newRev
//                            
//                            self.lix[index] = itemTotalmenteAtualizado
//                            
//                            print("Sucesso! Lixeira '\(itemTotalmenteAtualizado.nome)' atualizada localmente.")
//                        }
//                    }
//                } catch {
//                    print("Erro ao decodificar a resposta do update: \(error)")
//                }
//            }
//        }
//        
//        task.resume()
//    }

    func update(lixeiraItem: LixeiraModel, completion: @escaping (Bool) -> Void) {
        
        guard let url = URL(string: "\(urldb)updateTrash") else {
            print("Algo deu errado no update")
            completion(false) // Notifica a View sobre a falha
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let jsonData = try JSONEncoder().encode(lixeiraItem)
            request.httpBody = jsonData
        } catch {
            print("Erro ao codificar o objeto em JSON: \(error)")
            completion(false)
            return
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Erro na requisição de update: \(error)")
                DispatchQueue.main.async { completion(false) }
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                print("Erro no servidor - Status Code: \((response as? HTTPURLResponse)?.statusCode ?? 0)")
                DispatchQueue.main.async { completion(false) }
                return
            }
            
            if let data = data {
                do {
                    let serverResponse = try JSONDecoder().decode(ServerResponse.self, from: data)
                    let newRev = serverResponse.result.rev
                    
                    DispatchQueue.main.async {
                        if let index = self.lix.firstIndex(where: { $0.id == lixeiraItem.id }) {
                            var itemTotalmenteAtualizado = lixeiraItem
                            itemTotalmenteAtualizado.rev = newRev
                            self.lix[index] = itemTotalmenteAtualizado
                            
                            print("Sucesso! Lixeira '\(itemTotalmenteAtualizado.nome)' atualizada localmente.")
                            completion(true)
                        } else {
                            completion(false)
                        }
                    }
                } catch {
                    print("Erro ao decodificar a resposta do update: \(error)")
                    DispatchQueue.main.async { completion(false) }
                }
            } else {
                DispatchQueue.main.async { completion(false) }
            }
        }
        
        task.resume()
    }
}
