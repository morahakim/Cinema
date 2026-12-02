//
//  MoviePresenter.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

@MainActor
final class MoviePresenter: MoviePresenterProtocol {
    private weak var view: MovieViewProtocol?
    private var interactor: MovieInteractorInputProtocol
    private let router: MovieRouterProtocol
    private let genre: Genre
    
    private var movies: [Movie] = []
    private var currentPage = 1
    private var totalPage = 1
    private var isLoading = false
    
    init(view: MovieViewProtocol? = nil, interactor: MovieInteractorInputProtocol, router: MovieRouterProtocol, genre: Genre) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.genre = genre
    }
    
    func onViewDidLoad() {
        loadMovies()
    }
    
    func onRetryTapped() {
        loadMovies()
    }
    
    func onLoadMore() {
        guard !isLoading else {return}
        guard currentPage < totalPage else {return}
        
        currentPage += 1
        loadMovies(isLoadMore: true)
    }
    
    private func loadMovies(isLoadMore: Bool = false) {
        guard !isLoading else { return }
        isLoading = true
        
        if !isLoadMore {
            view?.showLoading()
        }
        
        Task {
            defer {
                isLoading = false
                view?.hideLoading()
            }
            
            do {
                let response = try await interactor.fetchMovies(genreId: genre.id, page: currentPage)
                totalPage = response.totalPages
                
                movies.append(contentsOf: response.results)
                
                if movies.isEmpty {
                    view?.showEmptyState()
                } else {
                    view?.showMovies(movies)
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
    
    func didSelectMovie(_ movie: Movie) {
        guard let view = view as? UIViewController else { return }
        router.navigateToMovieDetail(from: view, movie: movie)
    }
    
}
