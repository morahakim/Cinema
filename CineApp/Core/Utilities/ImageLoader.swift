//
//  ImageLoader.swift
//  CineApp
//
//  Created by Mora Hakim on 01/12/26.
//

import Foundation
import UIKit

final class ImageLoader {

    static let shared = ImageLoader()

    private let cache = NSCache<NSURL, UIImage>()

    private init() {}

    func loadImage(from url: URL) async throws -> UIImage {

        if let cachedImage = cache.object(
            forKey: url as NSURL
        ) {
            return cachedImage
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw ImageLoaderError.invalidResponse
        }

        guard let image = UIImage(data: data) else {
            throw ImageLoaderError.invalidImage
        }

        cache.setObject(image, forKey: url as NSURL)

        return image
    }
}

enum ImageLoaderError: Error {
    case invalidResponse
    case invalidImage
}
