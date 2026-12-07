//
//  MoviePresenter.swift
//  CineApp
//
//  Created by Mora Hakim on 02/12/26.
//

import Foundation

@MainActor
final class MovieDetailPresenter: MovieDetailPresenterProtocol {
    
    private weak var view: MovieDetailViewProtocol?
    private var interactor: MovieDetailInteractorInputProtocol
    private let movieId: Int
    
    private var isLoading = false
    
    init(view: MovieDetailViewProtocol? = nil, interactor: MovieDetailInteractorInputProtocol, movieId: Int) {
        self.view = view
        self.interactor = interactor
        self.movieId = movieId
    }
    
    func onViewDidLoad() {
        loadMovieDetail()
    }
    
    func onRetryTapped() {
        loadMovieDetail()
    }
    
    private func loadMovieDetail() {
        guard !isLoading else { return }
        
        isLoading = true
        view?.showLoading()
        
        Task {
            defer {
                isLoading = false
                view?.hideLoading()
            }
            
            do {
                let detail = try await interactor.fetchMovieDetails(movieId: movieId)
                view?.showMovieDetail(detail)
            } catch {
                view?.showError(error.localizedDescription)
            }
        }
    }
    
}
