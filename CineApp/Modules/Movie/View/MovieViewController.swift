//
//  MovieViewController.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

@MainActor
final class MovieViewController: UIViewController {

    var presenter: MoviePresenterProtocol?

    private var movies: [Movie] = []

    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.backgroundColor = .systemBackground
        collectionView.contentInset = UIEdgeInsets(
            top: 16,
            left: 16,
            bottom: 16,
            right: 16
        )

        return collectionView
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        return indicator
    }()

    private let stateLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    private let retryButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Try Again", for: .normal)
        button.titleLabel?.font = .systemFont(
            ofSize: 16,
            weight: .semibold
        )
        button.isHidden = true
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupCollectionView()
        setupActions()

        presenter?.onViewDidLoad()
    }

    private func setupUI() {
        view.backgroundColor = .systemBackground

        view.addSubview(collectionView)
        view.addSubview(activityIndicator)
        view.addSubview(stateLabel)
        view.addSubview(retryButton)

        collectionView.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        stateLabel.translatesAutoresizingMaskIntoConstraints = false
        retryButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            collectionView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            collectionView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            collectionView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),

            activityIndicator.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            activityIndicator.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),

            stateLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            stateLabel.centerYAnchor.constraint(
                equalTo: view.centerYAnchor,
                constant: -20
            ),
            stateLabel.leadingAnchor.constraint(
                greaterThanOrEqualTo: view.leadingAnchor,
                constant: 24
            ),
            stateLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: view.trailingAnchor,
                constant: -24
            ),

            retryButton.topAnchor.constraint(
                equalTo: stateLabel.bottomAnchor,
                constant: 16
            ),
            retryButton.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            )
        ])
    }

    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self

        collectionView.register(
            MovieCollectionViewCell.self,
            forCellWithReuseIdentifier: MovieCollectionViewCell.identifier
        )
    }

    private func setupActions() {
        retryButton.addTarget(
            self,
            action: #selector(retryTapped),
            for: .touchUpInside
        )
    }

    @objc private func retryTapped() {
        presenter?.onRetryTapped()
    }
}

// MARK: - UICollectionViewDataSource

extension MovieViewController: UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return movies.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: MovieCollectionViewCell.identifier,
            for: indexPath
        ) as? MovieCollectionViewCell else {
            return UICollectionViewCell()
        }

        let movie = movies[indexPath.item]
        cell.configure(with: movie)

        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension MovieViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        return CGSize(
            width: collectionView.bounds.width,
            height: 150
        )
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let contentHeight = scrollView.contentSize.height
        let scrollPosition = scrollView.contentOffset.y
            + scrollView.bounds.height

        if scrollPosition > contentHeight - 300 {
            presenter?.onLoadMore()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let movie = movies[indexPath.item]
        presenter?.didSelectMovie(movie)
    }
}

// MARK: - MovieViewProtocol

extension MovieViewController: MovieViewProtocol {

    func showLoading() {
        stateLabel.isHidden = true
        retryButton.isHidden = true
        activityIndicator.startAnimating()
    }

    func hideLoading() {
        activityIndicator.stopAnimating()
    }

    func showMovies(_ movies: [Movie]) {
        self.movies = movies

        stateLabel.isHidden = true
        retryButton.isHidden = true
        collectionView.isHidden = false

        collectionView.reloadData()
    }

    func showError(_ message: String) {
        collectionView.isHidden = true

        stateLabel.text = message
        stateLabel.isHidden = false
        retryButton.isHidden = false
    }

    func showEmptyState() {
        collectionView.isHidden = true
        retryButton.isHidden = true

        stateLabel.text = "No movies found."
        stateLabel.isHidden = false
    }
}
