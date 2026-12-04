//
//  ReviewInteractor.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation

final class ReviewInteractor: ReviewInteractorInputProtocol {
    
    private let apiService: TMDBAPIService
    
    init(apiService: TMDBAPIService) {
        self.apiService = apiService
    }
    
    func fetchReviews(movieId: Int, page: Int) async throws -> ReviewResponse {
        return try await apiService.fetchReviews(movieId: movieId, page: page)
    }
    
}
