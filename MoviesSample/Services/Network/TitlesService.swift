//
//  TitlesService.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

protocol TitlesService {
    func getTrendingTitles(type: MediaType) async throws -> [Title]
    func getTopRatedTitles(type: MediaType) async throws -> [Title]
    func getUpcomingTitles() async throws -> [Title]
    func searchTitles(type: MediaType, name: String) async throws -> [Title]
}

class MockTitlesService: TitlesService {
    
    func getTrendingTitles(type: MediaType) async throws -> [Title] {
        Title.samples
    }
    
    func getTopRatedTitles(type: MediaType) async throws -> [Title] {
        Title.samples
    }
    
    func getUpcomingTitles() async throws -> [Title] {
        Title.samples
    }
    
    func searchTitles(type: MediaType, name: String) async throws -> [Title] {
        Title.samples
    }
}

class TitlesServiceImpl: TitlesService {
    
    let networking: Networking
    
    init(networking: Networking = NetworkingImpl()) {
        self.networking = networking
    }
    
    func getTrendingTitles(type: MediaType) async throws -> [Title] {
        return try await networking.fetch(type: type, endpoint: .popular)
    }
    
    func getTopRatedTitles(type: MediaType) async throws -> [Title] {
        return try await networking.fetch(type: type, endpoint: .topRated)
    }
    
    func getUpcomingTitles() async throws -> [Title] {
        try await networking.fetch(type: .movie, endpoint: .upcoming)
    }
    
    func searchTitles(type: MediaType, name: String) async throws -> [Title] {
        try await networking.fetch(type: type, endpoint: .search(name))
    }
}
