//
//  TMDBConfiguration.swift
//  CineApp
//
//  Created by Mora Hakim on 30/11/26.
//

import Foundation

enum TMDBConfiguration {
    static var accessToken: String {
        Bundle.main.object(forInfoDictionaryKey: "TMDBAccessToken") as? String ?? ""
    }
}
