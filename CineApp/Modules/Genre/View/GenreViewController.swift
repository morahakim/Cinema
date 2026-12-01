//
//  GenreViewController.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import UIKit

final class GenreViewController: UIViewController {
    var presenter: GenrePresenterProtocol!
    private var genres: [Genre] = []
    
    override func viewDidLoad() {
        setupUI()
        setupActions()
        setupNSConstraints()
        
        presenter.onViewDidLoad()
    }
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(
            top: 20,
            left: 20,
            bottom: 20,
            right: 20
        )
        
        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        
        collectionView.backgroundColor = .systemBackground
        collectionView.dataSource = self
        collectionView.delegate = self
        
        collectionView.register(GenreCollectionViewCell.self, forCellWithReuseIdentifier: GenreCollectionViewCell.identifier)
        
        return collectionView
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView()
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    private let stateLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .secondaryLabel
        label.font = .systemFont(ofSize: 15)
        
        return label
    }()
    
    private let button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Try again", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)
        return button
    }()
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "Discover"
        
        view.addSubview(collectionView)
        view.addSubview(activityIndicator)
        view.addSubview(stateLabel)
        view.addSubview(button)
    }
    
    private func setupNSConstraints() {
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        stateLabel.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            stateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            stateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor,constant: -15),
            
            stateLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 30),
            
            stateLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -30),
            
            button.topAnchor.constraint(equalTo: stateLabel.bottomAnchor, constant: 16),
            
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    private func setupActions() {
        button.addTarget(self, action: #selector(retryButtonTapped), for: .touchUpInside)
    }
    
    @objc private func retryButtonTapped() {
        presenter.onRetryTapped()
    }
}

extension GenreViewController: GenreViewProtocol {
    func showLoading() {
        collectionView.isHidden = true
        stateLabel.isHidden = true
        button.isHidden = true
        
        activityIndicator.startAnimating()
    }
    
    func hideLoading() {
        activityIndicator.stopAnimating()
    }
    
    func showGenres(_ genres: [Genre]) {
        self.genres = genres
        button.isHidden = true
        stateLabel.isHidden = true
        collectionView.isHidden = false
        
        collectionView.reloadData()
    }
    
    func showEmptyState() {
        collectionView.isHidden = true
        stateLabel.isHidden = false
        stateLabel.text = "no movies"
        button.isHidden = false
    }
    
    func showError(_ message: String) {
        collectionView.isHidden = true
        stateLabel.text = message
        stateLabel.isHidden = false
        button.isHidden = false
    }
}

extension GenreViewController: UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return genres.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: GenreCollectionViewCell.identifier, for: indexPath) as? GenreCollectionViewCell else {
            return UICollectionViewCell()
        }
        
        cell.configure(with: genres[indexPath.item])
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let horizontalInsets: CGFloat = 40
        let spacing: CGFloat = 12
        
        let availableWidth = collectionView.bounds.width - horizontalInsets - spacing
        let itemWidth = availableWidth / 2
        
        return CGSize(
            width: itemWidth, height: 80
        )
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        let genre = genres[indexPath.item]
        presenter?.didSelectGenre(genre)
    }
}
