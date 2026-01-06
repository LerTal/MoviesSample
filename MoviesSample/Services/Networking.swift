//
//  Networking.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

import Foundation
import UIKit

// MARK: - DTOs

struct ResultsDTO: Codable {
    let results: [TitleDTO]
}

struct TitleDTO: Codable {
    let id: Int
    let title: String?
    let releaseDate: String?
    let overview: String?
    let posterPath: String?
    let name: String?
    
    func getTitleObj() -> Title {
        Title(
            id: "\(id)",
            title: title ?? name ?? "????",
            releaseDate: releaseDate,
            info: overview,
            posterPath: posterPath
        )
    }
}

// MARK: - Enums

enum Endpoint {
    case topRated
    case popular
    case upcoming
    case search(String)
    
    func path(type: MediaType) -> String {
        switch self {
        case .topRated: return "/3/\(type.rawValue)/top_rated"
        case .popular:  return "/3/\(type.rawValue)/popular"
        case .upcoming: return "/3/\(type.rawValue)/upcoming"
        case .search:   return "/3/search/\(type.rawValue)"
        }
    }
}

enum MediaType: String {
    case movie
    case tv
}

enum NetworkingError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case badResponseCode(code: Int)
    case jsonDecodingError(error: Error)
}

// MARK: - Networking

protocol Networking {
    func fetch(type: MediaType, endpoint: Endpoint) async throws -> [Title]
//    func fetchPoster(path: String) async throws -> Data?
}

struct NetworkingImpl: Networking {
    let apiKey = NetworkingConfig.share.apiKey
    let baseURL = NetworkingConfig.share.baseURL
    let baseImageURL = NetworkingConfig.share.baseImageURL
    let urlsession: URLSession
    
    init(urlsession: URLSession = .shared) {
        self.urlsession = urlsession
    }
    
    func fetch(type: MediaType, endpoint: Endpoint) async throws -> [Title] {
        let url = try urlFactory(type: type, endpoint: endpoint)
        
        let (data, urlResponse) = try await urlsession.data(from: url)
        
        guard let httpResponse = urlResponse as? HTTPURLResponse else {
            throw NetworkingError.invalidResponse
        }
        
        let statusCode = httpResponse.statusCode
        guard (200..<300).contains(statusCode) else {
            throw NetworkingError.badResponseCode(code: statusCode)
        }
        
//        print("\(String.init(data: data, encoding: .utf8))")
        
        let jsonDecoder = JSONDecoder()
        jsonDecoder.keyDecodingStrategy = .convertFromSnakeCase
        do {
            let resultsDTO = try jsonDecoder.decode(ResultsDTO.self, from: data)
            return resultsDTO.results.map { $0.getTitleObj() }
        }
        catch {
            throw NetworkingError.jsonDecodingError(error: error)
        }
    }
    
//    func fetchPoster(path: String) async throws -> Data? {
//        let url = URL(string: baseImageURL + path)!
//        let (data, urlResponse) = try await urlsession.data(from: url)
//        
//        guard let httpResponse = urlResponse as? HTTPURLResponse else {
//            throw NetworkingError.invalidResponse
//        }
//        
//        let statusCode = httpResponse.statusCode
//        guard (200..<300).contains(statusCode) else {
//            throw NetworkingError.badResponseCode(code: statusCode)
//        }
//        
//        return data
//    }
    
    //MARK: Private
    
    // https://api.themoviedb.org/3/movie/top_rated
    // https://api.themoviedb.org/3/movie/popular
    // https://api.themoviedb.org/3/tv/top_rated
    // https://api.themoviedb.org/3/tv/popular
    // https://api.themoviedb.org/3/movie/upcoming
    // https://api.themoviedb.org/3/search/movie
    
    private func urlFactory(type: MediaType, endpoint: Endpoint) throws -> URL {
        guard var components = URLComponents(string: baseURL) else {
            throw NetworkingError.invalidURL
        }
        
        components.path = endpoint.path(type: type)
        
        var queryItems = [URLQueryItem(name: "api_key", value: apiKey)]
        if case let .search(text) = endpoint {
            queryItems.append(URLQueryItem(name: "query", value: text))
        }
        
        components.queryItems = queryItems
        
        guard let url = components.url else { throw NetworkingError.invalidURL }
        return url
    }
}
