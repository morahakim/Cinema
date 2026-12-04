//
//  ReviewPresenter.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation

@MainActor
final class ReviewPresenter: ReviewPresenterProtocol {
    
    private weak var view: ReviewViewProtocol?
    private let interactor: ReviewInteractorInputProtocol
    private let movieId: Int
    
    private var reviews: [Review] = []
    private var currentPage = 1
    private var totalPage = 1
    private var isLoading = false
    
    init(view: ReviewViewProtocol? = nil, interactor: ReviewInteractorInputProtocol, movieId: Int, reviews: [Review], currentPage: Int = 1, totalPage: Int = 1, isLoading: Bool = false) {
        self.view = view
        self.interactor = interactor
        self.movieId = movieId
        self.reviews = reviews
        self.currentPage = currentPage
        self.totalPage = totalPage
        self.isLoading = isLoading
    }
    
    func onViewDidLoad() {
        loadReviews()
    }
    
    func onRetryTapped() {
        loadReviews()
    }
    
    func onLoadMore() {
        guard !isLoading, currentPage < totalPage else {
            return
        }
        
        currentPage += 1
        loadReviews(isLoadMore: true)
    }
    
    private func loadReviews(isLoadMore: Bool = false) {
        guard !isLoading else { return }
        
        isLoading = true
        
        if !isLoadMore {
            view?.showLoading()
        }
        
        Task {
            defer {
                view?.hideLoading()
            }
            
            do {
                let response = try await interactor.fetchReviews(movieId: movieId, page: currentPage)
                
                totalPage = response.totalPages
                
                if isLoadMore {
                    reviews.append(contentsOf: response.results)
                } else {
                    reviews = response.results
                }
                
                if reviews.isEmpty {
                    view?.showEmptyState()
                } else {
                    view?.showReviews(reviews)
                }
            } catch {
                if isLoadMore {
                    currentPage -= 1
                } else {
                    view?.showError(error.localizedDescription)
                }
            }
        }
    }
    
    
}
