//
//  TMDBAPIService.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import Foundation

protocol TMDBAPIServiceProtocol {
    func fetchMovieGenres() async throws -> [Genre]
}

final class TMDBAPIService: TMDBAPIServiceProtocol {
    
    private let baseURL = "https://api.themoviedb.org/3"
    private let accessToken: String
    private let session: URLSession
    
    init(accessToken: String, session: URLSession = .shared) {
        self.accessToken = accessToken
        self.session = session
    }
    
    func fetchMovieGenres() async throws -> [Genre] {
        
        guard !accessToken.isEmpty else {
            throw TMDBError.missingAccessToken
        }
        
        guard let url = URL(string: "\(baseURL)/genre/movie/list") else {
            throw TMDBError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw TMDBError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw TMDBError.httpError(statusCode: httpResponse.statusCode)
        }
        
        do {
            let result = try JSONDecoder().decode(GenreResponse.self, from: data)
            return result.genres
        } catch {
            throw TMDBError.decodingFailed
        }
    }
    
    
}

private struct GenreResponse: Decodable {
    let genres: [Genre]
}


enum TMDBError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingFailed
    case missingAccessToken
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "invalid API URL"
        case .invalidResponse:
            return "invalid response url"
        case .httpError(let statusCode):
            return "server returned status code: \(statusCode)"
        case .decodingFailed:
            return "failed to decode movie"
        case .missingAccessToken:
            return "access token is missing out"
        }
    }
}
