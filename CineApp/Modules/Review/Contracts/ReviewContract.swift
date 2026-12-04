//
//  ReviewContract.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation
import UIKit

// MARK: - View

@MainActor
protocol ReviewViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func showReviews(_ reviews: [Review])
    func showEmptyState()
    func showError(_ message: String)
}

// MARK: - Presenter

@MainActor
protocol ReviewPresenterProtocol: AnyObject {
    func onViewDidLoad()
    func onRetryTapped()
    func onLoadMore()
}

// MARK: - Interactor

protocol ReviewInteractorInputProtocol: AnyObject {
    func fetchReviews(movieId: Int, page: Int) async throws -> ReviewResponse
}

// MARK: - Router

@MainActor
protocol ReviewRouterProtocol: AnyObject {
    static func createModule(movieId: Int) -> UIViewController
}
