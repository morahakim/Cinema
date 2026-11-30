//
//  GenreRouter.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import UIKit

@MainActor
final class GenreRouter: GenreRouterProtocol {

    static func createModule() -> UIViewController {
        let view = GenreViewController()

        let apiService = TMDBAPIService(
            accessToken: TMDBConfiguration.accessToken
        )

        let interactor = GenreInteractor(
            apiService: apiService
        )

        let presenter = GenrePresenter(
            view: view,
            interactor: interactor
        )

        view.presenter = presenter

        return view
    }
}
