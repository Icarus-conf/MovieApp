//
//  Movie.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 28/12/2025.
//

import Foundation

struct TMDBAPIOBject: Decodable {
    var results: [Movie] = []
}

struct Movie: Decodable, Identifiable, Hashable {
    var id: Int?
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
    
    static var previewMovies = [
        Movie(
            id: 1,
            title: "BeetleJuice",
            name: "BeetleJuice",
            overview: "A movie about BeetleJuice",
            posterPath: Constants.testTitleURL
        ),
        Movie(id: 2, title: "Pulp Fiction", name: "Pulp Fiction", overview: "A movie about Pulp Fiction", posterPath: Constants.testTitleURL2),
        Movie(id: 3, title: "The Dark Knight", name: "The Dark Knight", overview: "A movie about the Dark Knight", posterPath: Constants.testTitleURL3)
    ]
}
