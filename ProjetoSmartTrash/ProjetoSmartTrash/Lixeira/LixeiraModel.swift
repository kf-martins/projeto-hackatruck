//
//  Lixeira.swift
//  ProjetoSmartTrash
//
//  Created by Turma01-17 on 02/10/25.
//
import Foundation
import MapKit

struct LixeiraModel: Codable, Hashable, Identifiable {
    var id: String
    var rev: String
    var nome: String
    var lat: Double
    var long: Double
    var presencahumano: Int

    private enum CodingKeys: String, CodingKey {
        case id = "_id"
        case rev = "_rev"
        case nome, lat, long
        case presencahumano = "presencaHumano"
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: lat, longitude: long)
    }
}

struct ServerResponse: Codable {
    let result: UpdateResult
}

struct UpdateResult: Codable {
    let id: String
    let rev: String
}
