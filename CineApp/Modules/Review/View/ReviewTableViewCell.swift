//
//  ReviewTableViewCell.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation
import UIKit

final class ReviewTableViewCell: UITableViewCell {

    static let identifier = "ReviewTableViewCell"

    private let authorLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        return label
    }()

    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .secondaryLabel
        return label
    }()

    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()

    private let contentLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.numberOfLines = 0
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        [
            authorLabel,
            ratingLabel,
            dateLabel,
            contentLabel
        ].forEach {
            contentView.addSubview($0)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            authorLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),
            authorLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            ratingLabel.centerYAnchor.constraint(
                equalTo: authorLabel.centerYAnchor
            ),
            ratingLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            dateLabel.topAnchor.constraint(
                equalTo: authorLabel.bottomAnchor,
                constant: 4
            ),
            dateLabel.leadingAnchor.constraint(
                equalTo: authorLabel.leadingAnchor
            ),
            dateLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            contentLabel.topAnchor.constraint(
                equalTo: dateLabel.bottomAnchor,
                constant: 10
            ),
            contentLabel.leadingAnchor.constraint(
                equalTo: authorLabel.leadingAnchor
            ),
            contentLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),
            contentLabel.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            )
        ])
    }

    func configure(with review: Review) {
        authorLabel.text = review.author

        if let rating = review.authorDetails.rating {
            ratingLabel.text = "⭐ \(rating)/10"
        } else {
            ratingLabel.text = "No rating"
        }

        dateLabel.text = review.createdAt
        contentLabel.text = review.content
    }
}
