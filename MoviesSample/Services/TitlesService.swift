//
//  TitlesService.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

protocol TitlesService {
    func getTrendingMovies() async throws -> [Title]
    func getTrendingTVShows() async throws -> [Title]
    func getTopRatedMovies() async throws -> [Title]
    func getTopRatedTVShows() async throws -> [Title]
    func getUpcomingTitles() async throws -> [Title]
    func searchMovies(title: String) async throws -> [Title]
}

class MockTitlesService: TitlesService {
    
    func getTrendingMovies() async throws -> [Title] {
        Title.samples
    }
    
    func getTrendingTVShows() async throws -> [Title] {
        Title.samples
    }
    
    func getTopRatedMovies() async throws -> [Title] {
        Title.samples
    }
    
    func getTopRatedTVShows() async throws -> [Title] {
        Title.samples
    }
    
    func getUpcomingTitles() async throws -> [Title] {
        Title.samples
    }
    
    func searchMovies(title: String) async throws -> [Title] {
        Title.samples
    }
}

class TitlesServiceImpl: TitlesService {
    
    let networking: Networking
    
    init(networking: Networking = NetworkingImpl()) {
        self.networking = networking
    }
    
    func getTrendingMovies() async throws -> [Title] {
        do {
            return try await networking.fetch(type: .movie, endpoint: .popular)
        }
        catch {
            print("\(#function)   Error fetching data: \(error)")
            fatalError() // TODO: update to error
        }
    }
    
    func getTrendingTVShows() async throws -> [Title] {
        do {
            return try await networking.fetch(type: .tv, endpoint: .popular)
        }
        catch {
            print("\(#function)   Error fetching data: \(error)")
            fatalError() // TODO: update to error
        }
    }
    
    func getTopRatedMovies() async throws -> [Title] {
        do {
            return try await networking.fetch(type: .movie, endpoint: .topRated)
        }
        catch {
            print("\(#function)   Error fetching data: \(error)")
            fatalError() // TODO: update to error
        }
    }
    
    func getTopRatedTVShows() async throws -> [Title] {
        do {
            return try await networking.fetch(type: .tv, endpoint: .topRated)
        }
        catch {
            print("\(#function)   Error fetching data: \(error)")
            fatalError() // TODO: update to error
        }
    }
    
    func getUpcomingTitles() async throws -> [Title] {
        do {
            return try await networking.fetch(type: .movie, endpoint: .upcoming)
        }
        catch {
            print("\(#function)   Error fetching data: \(error)")
            fatalError() // TODO: update to error
        }
    }
    
    func searchMovies(title: String) async throws -> [Title] {
        try await networking.fetch(type: .movie, endpoint: .search(title))
    }
}
