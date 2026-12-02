//
//  MovieRouter.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

@MainActor
final class MovieRouter: MovieRouterProtocol {

    static func createModule(genre: Genre) -> UIViewController {

        let view = MovieViewController()
        
        let router = MovieRouter()

        let apiService = TMDBAPIService(
            accessToken: TMDBConfiguration.accessToken
        )

        let interactor = MovieInteractor(
            apiService: apiService
        )

        let presenter = MoviePresenter(
            view: view,
            interactor: interactor, router: router,
            genre: genre
        )

        view.presenter = presenter
        view.title = genre.name

        return view
    }
    
    func navigateToMovieDetail(from view: UIViewController, movie: Movie) {
        let detailViewController = MovieDetailRouter.createModule(movieId: movie.id)
        view.navigationController?.pushViewController(detailViewController, animated: true)
    }
    
}
