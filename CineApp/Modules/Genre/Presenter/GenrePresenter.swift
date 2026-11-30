//
//  GenrePresenter.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import Foundation

@MainActor
final class GenrePresenter: GenrePresenterProtocol {
    
    private weak var view: GenreViewProtocol?
    private let interactor: GenreInteractorInputProtocol
    
    init(view: GenreViewProtocol? = nil, interactor: GenreInteractorInputProtocol) {
        self.view = view
        self.interactor = interactor
    }
    
    func onViewDidLoad() {
        Task {
            await fetchGenres()
        }
    }
    
    func onRetryTapped() {
        loadGenres()
    }
    
    private func loadGenres() {
        Task {
            await fetchGenres()
        }
    }
    
    private func fetchGenres() async {
        view?.showLoading()
        
        defer {
            view?.hideLoading()
        }
        
        do {
            let genres = try await interactor.fetchGenres()
            
            guard !genres.isEmpty else {
                view?.showEmptyState()
                return
            }
            view?.showGenres(genres)
        } catch {
            view?.showError("error for show the genre")
        }
    }
}
