//
//  MovieCollectionViewCell.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

final class MovieCollectionViewCell: UICollectionViewCell {

    static let identifier = "MovieCollectionViewCell"
    
    private var imageTask: Task<Void, Never>?
    private var representedURL: URL?

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        label.numberOfLines = 2
        return label
    }()

    private let overviewLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .secondaryLabel
        label.numberOfLines = 3
        return label
    }()

    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemOrange
        return label
    }()
    
    private let posterImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
        imageView.backgroundColor = .tertiarySystemBackground
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()

        imageTask?.cancel()
        imageTask = nil
        representedURL = nil

        posterImageView.image = UIImage(systemName: "film")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            overviewLabel,
            ratingLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.distribution = .fill

        contentView.addSubview(posterImageView)
        contentView.addSubview(stackView)

        posterImageView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            posterImageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 10
            ),
            posterImageView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 10
            ),
            posterImageView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -10
            ),
            posterImageView.widthAnchor.constraint(equalToConstant: 85),

            stackView.leadingAnchor.constraint(
                equalTo: posterImageView.trailingAnchor,
                constant: 12
            ),
            stackView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),
            stackView.centerYAnchor.constraint(
                equalTo: contentView.centerYAnchor
            )
        ])
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        overviewLabel.text = movie.overview
        ratingLabel.text = "★ \(String(format: "%.1f", movie.voteAverage))"

        imageTask?.cancel()
        imageTask = nil
        representedURL = nil

        posterImageView.image = UIImage(systemName: "film")

        guard let posterPath = movie.posterPath,
              let imageURL = URL(
                string: "https://image.tmdb.org/t/p/w500\(posterPath)"
              ) else {
            return
        }

        representedURL = imageURL

        imageTask = Task { [weak self] in
            do {
                let image = try await ImageLoader.shared.loadImage(
                    from: imageURL
                )

                guard !Task.isCancelled,
                      let self,
                      self.representedURL == imageURL else {
                    return
                }

                self.posterImageView.image = image

            } catch {
                guard !Task.isCancelled else { return }
                print("Poster loading error:", error)
            }
        }
    }
}
