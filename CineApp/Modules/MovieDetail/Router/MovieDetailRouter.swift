//
//  MovieDetailRouter.swift
//  CineApp
//
//  Created by Mora Hakim on 02/12/26.
//

import UIKit

final class MovieDetailRouter: MovieDetailRouterProtocol {
    static func createModule(movieId: Int) -> UIViewController {
        let view = MovieDetailViewController()
        
        let apiService = TMDBAPIService(accessToken: TMDBConfiguration.accessToken)
        let interactor = MovieDetailInteractor(apiService: apiService)
        
        let presenter = MovieDetailPresenter(view: view, interactor: interactor, movieId: movieId)
        
        view.presenter = presenter
        
        return view
    }
}
