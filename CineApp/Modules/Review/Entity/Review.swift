//
//  Review.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation

struct Review: Decodable, Identifiable {
    let id: String
    let author: String
    let authorDetails: AuthorDetails
    let content: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case author
        case authorDetails = "author_details"
        case content
        case createdAt = "created_at"
    }
}

struct AuthorDetails: Decodable {
    let username: String?
    let rating: Double?
}
