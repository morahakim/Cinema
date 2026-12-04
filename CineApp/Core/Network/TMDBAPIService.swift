//
//  TMDBAPIService.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import Foundation

protocol TMDBAPIServiceProtocol {
    func fetchMovieGenres() async throws -> [Genre]
    func fetchMovies(genreId: Int, page: Int) async throws -> MovieResponse
    func fetchMovieDetails(movieId: Int) async throws -> MovieDetail
    func fetchReviews(movieId: Int, page: Int) async throws -> ReviewResponse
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
    
    func fetchMovies(genreId: Int, page: Int) async throws -> MovieResponse {
        guard !accessToken.isEmpty else {
            throw TMDBError.missingAccessToken
        }
        
        var components = URLComponents(string: "\(baseURL)/discover/movie")
        
        components?.queryItems = [
            URLQueryItem(name: "with_genres", value: String(genreId)),
            URLQueryItem(name: "page", value: String(page))
        ]
        
        guard let url = components?.url else {
            throw TMDBError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw TMDBError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            _ = String(
                data: data,
                encoding: .utf8
            ) ?? "No response body"

            throw TMDBError.httpError(statusCode: httpResponse.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(MovieResponse.self, from: data)
        } catch {
            throw TMDBError.decodingFailed
        }
    }
    
    func fetchMovieDetails(movieId: Int) async throws -> MovieDetail {
        guard !accessToken.isEmpty else {
            throw TMDBError.missingAccessToken
        }
        
        guard let url = URL(string: "\(baseURL)/movie/\(movieId)") else {
            throw TMDBError.missingAccessToken
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw TMDBError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw TMDBError.httpError(statusCode: httpResponse.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(MovieDetail.self, from: data)
        } catch {
            throw TMDBError.decodingFailed
        }
    }
    
    func fetchReviews(movieId: Int, page: Int) async throws -> ReviewResponse {
        guard let url = URL(string: "\(baseURL)/movie/\(movieId)/reviews?page=\(page)") else {
            throw TMDBError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw TMDBError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw TMDBError.httpError(statusCode: httpResponse.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(ReviewResponse.self, from: data)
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
