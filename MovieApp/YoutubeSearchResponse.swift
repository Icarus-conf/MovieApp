//
//  YoutubeSearchResponse.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 30/12/2025.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties
}

struct IdProperties: Codable {
    let videoId: String?
}
