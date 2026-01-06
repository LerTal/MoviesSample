//
//  NetworkingConfig.swift
//  MoviesSample
//
//  Created by Tal L on 06/01/2026.
//

import Foundation

enum NetworkingConfigError: Error {
    case fileNotFound
}

struct NetworkingConfig: Codable {
    let apiKey: String
    let baseURL: String
    let baseImageURL: String
    
    enum CodingKeys: String, CodingKey {
        case apiKey = "API_KEY"
        case baseURL = "BASE_URL"
        case baseImageURL = "BASE_IMAGE_URL"
    }
    
    private init(apiKey: String, baseURL: String, baseImageURL: String) {
        self.apiKey = apiKey
        self.baseURL = baseURL
        self.baseImageURL = baseImageURL
    }
    
    static let share: NetworkingConfig = {
        do {
            return try loadConfig()
        }
        catch {
            fatalError("Failed to load NetworkingConfig: \(error)")
        }
    }()
    
    private static func loadConfig() throws -> NetworkingConfig {
        guard let url = Bundle.main.url(forResource: "NetworkingConfig", withExtension: "json") else {
            throw NetworkingConfigError.fileNotFound
        }
        
        let data = try Data(contentsOf: url)
        let jsonDecoder = JSONDecoder()
        return try jsonDecoder.decode(NetworkingConfig.self, from: data)
    }
}
