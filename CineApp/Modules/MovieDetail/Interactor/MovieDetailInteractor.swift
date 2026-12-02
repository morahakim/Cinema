//
//  MovieInteractor.swift
//  CineApp
//
//  Created by Mora Hakim on 02/12/26.
//

import Foundation

final class MovieDetailInteractor: MovieDetailInteractorInputProtocol {
    private let apiService: TMDBAPIServiceProtocol
    
    init(apiService: TMDBAPIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchMovieDetails(movieId: Int) async throws -> MovieDetail {
        return try await apiService.fetchMovieDetails(movieId: movieId)
    }
}
