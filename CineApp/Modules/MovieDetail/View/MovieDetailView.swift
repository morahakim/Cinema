//
//  MovieDetailView.swift
//  CineApp
//
//  Created by Mora Hakim on 02/12/26.
//

import UIKit

final class MovieDetailViewController: UIViewController {
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    var presenter: MovieDetailPresenterProtocol?
    
    private let backdropImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
        image.backgroundColor = .secondarySystemBackground
        return image
    }()
    
    private let titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.font = .boldSystemFont(ofSize: 24)
        titleLabel.numberOfLines = 0
        return titleLabel
    }()
    
    private let metaDataLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()
    
    private let overviewTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Overview"
        label.font = .boldSystemFont(ofSize: 18)
        return label
    }()
    
    private let overviewLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 15)
        label.numberOfLines = 0
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupLayout()
        presenter?.onViewDidLoad()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        title = "Movie Detail"
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        [
            backdropImage,
            titleLabel,
            metaDataLabel,
            overviewTitleLabel,
            overviewLabel].forEach {
                contentView.addSubview($0)
            }
        
    }
    
    private func setupLayout() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        [
            backdropImage, titleLabel, metaDataLabel, overviewTitleLabel, overviewLabel
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            backdropImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            backdropImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            backdropImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            backdropImage.heightAnchor.constraint(equalToConstant: 220),
            
            titleLabel.topAnchor.constraint(equalTo: backdropImage.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            metaDataLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            metaDataLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            metaDataLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            overviewTitleLabel.topAnchor.constraint(equalTo: metaDataLabel.bottomAnchor, constant: 24),
            overviewTitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            overviewTitleLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            overviewLabel.topAnchor.constraint(equalTo: overviewTitleLabel.bottomAnchor, constant: 8),
            overviewLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            overviewLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            overviewLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24)
        ])
    }
}

extension MovieDetailViewController: MovieDetailViewProtocol {
    func showLoading() {
        
    }
    
    func hideLoading() {
        
    }
    
    func showMovieDetail(_ detail: MovieDetail) {
        titleLabel.text = detail.title

        let rating = String(format: "%.1f", detail.voteAverage)
        let releaseDate = detail.releaseDate ?? "Unknown release date"
        let runtime = detail.runtime.map { "\($0) min" } ?? "Unknown runtime"
        let genres = detail.genres.map { $0.name }.joined(separator: ", ")

        metaDataLabel.text = """
        ⭐ \(rating) - \(releaseDate)
        \(runtime) - \(genres)
        """

        overviewLabel.text = detail.overview.isEmpty ? "No overview" : detail.overview

        if let backdropPath = detail.backdropPath,
           let url = URL(string: "https://image.tmdb.org/t/p/w780\(backdropPath)") {
            Task {
                do {
                    let image = try await ImageLoader.shared.loadImage(from: url)
                    backdropImage.image = image
                } catch {
                    print("Backdrop image error:", error)
                }
            }
        }
    }
    
    func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Something went wrong", message: message, preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Retry", style: .cancel))
        present(alert, animated: true)
    }
    
    
}
