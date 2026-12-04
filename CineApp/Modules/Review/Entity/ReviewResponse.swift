//
//  ReviewRespinse.swift
//  CineApp
//
//  Created by Mora Hakim on 04/12/26.
//

import Foundation

struct ReviewResponse: Decodable {
    let page: Int
    let results: [Review]
    let totalPages: Int
    let totalResults: Int

    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

