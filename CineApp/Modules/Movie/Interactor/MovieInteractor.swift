//
//  MovieInteractor.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation

final class MovieInteractor: MovieInteractorInputProtocol {
    
    private let apiService: TMDBAPIServiceProtocol
    
    init(apiService: TMDBAPIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchMovies(genreId: Int, page: Int) async throws -> MovieResponse {
        return try await apiService.fetchMovies(genreId: genreId, page: page)
    }
}
