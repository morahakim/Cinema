//
//  MovieDetailContract.swift
//  CineApp
//
//  Created by Mora Hakim on 02/12/26.
//

import UIKit

@MainActor
protocol MovieDetailViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func showMovieDetail(_ detail: MovieDetail)
    func showError(_ message: String)
}

@MainActor
protocol MovieDetailPresenterProtocol: AnyObject {
    func onViewDidLoad()
    func onRetryTapped()
}

@MainActor
protocol MovieDetailInteractorInputProtocol: AnyObject {
    func fetchMovieDetails(movieId: Int) async throws -> MovieDetail
}

@MainActor
protocol MovieDetailRouterProtocol: AnyObject {
    static func createModule(movieId: Int) -> UIViewController
}
