//
//  GenreContracts.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import UIKit

@MainActor
protocol GenreViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func showGenres(_ genres: [Genre])
    func showEmptyState()
    func showError(_ message: String)
}

@MainActor
protocol GenrePresenterProtocol: AnyObject {
    func onViewDidLoad()
    func onRetryTapped()
    func didSelectGenre(_ genre: Genre)
}

@MainActor
protocol GenreInteractorInputProtocol: AnyObject {
    func fetchGenres() async throws -> [Genre]
}

@MainActor
protocol GenreRouterProtocol: AnyObject {
    static func createModule() -> UIViewController
    func navigateToMovies(from view: UIViewController, genre: Genre)
}
