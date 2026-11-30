//
//  GenreInteractor.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import Foundation

final class GenreInteractor: GenreInteractorInputProtocol {
    
    private let apiService: TMDBAPIServiceProtocol
    
    init(apiService: TMDBAPIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchGenres() async throws -> [Genre] {
        return try await apiService.fetchMovieGenres()
    }
}
