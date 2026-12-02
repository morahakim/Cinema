//
//  MovieContracts.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

@MainActor
protocol MovieViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func showMovies(_ movies: [Movie])
    func showError(_ message: String)
    func showEmptyState()
}

@MainActor
protocol MoviePresenterProtocol: AnyObject {
    func onViewDidLoad()
    func onRetryTapped()
    func onLoadMore()
    func didSelectMovie(_ movie: Movie)
}

protocol MovieInteractorInputProtocol: AnyObject {
    func fetchMovies(
        genreId: Int,
        page: Int
    ) async throws -> MovieResponse
}

@MainActor
protocol MovieRouterProtocol: AnyObject {
    static func createModule(genre: Genre) -> UIViewController
    func navigateToMovieDetail(from view: UIViewController, movie: Movie)
}
