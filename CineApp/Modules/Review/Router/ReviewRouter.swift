//
//  ReviewRouter.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import UIKit

final class ReviewRouter: ReviewRouterProtocol {

    static func createModule(movieId: Int) -> UIViewController {

        let view = ReviewViewController()

        let apiService = TMDBAPIService(accessToken: TMDBConfiguration.accessToken)
        let interactor = ReviewInteractor(apiService: apiService)
        

        let presenter = ReviewPresenter(
            view: view,
            interactor: interactor,
            movieId: movieId
        )

        view.presenter = presenter

        return view
    }
}

