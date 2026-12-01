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
        
        let router = GenreRouter()

        let presenter = GenrePresenter(
            view: view,
            interactor: interactor, router: router
        )

        view.presenter = presenter

        return view
    }
    
    func navigateToMovies(from view: UIViewController, genre: Genre) {
        let movieViewController = MovieRouter.createModule(genre: genre)
        view.navigationController?.pushViewController(
            movieViewController,
            animated: true
        )
    }
}
