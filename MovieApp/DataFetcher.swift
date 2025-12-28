//
//  DataFetcher.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 29/12/2025.
//

import Foundation

struct DataFetcher {
    
    let tmdbBaseURL = APIConfig.shared?.tmdbBaseURL
    let tmdbAPIKey = APIConfig.shared?.tmdbAPIKey
    
    
    func fetchMovies(for media:String, by type:String) async throws -> [Movie] {

        let fetchMoviesURL = try buildURL(media: media, type: type)
        
        guard let fetchMoviesURL = fetchMoviesURL else {
            throw NetworkError.urlBuildFailed
        }
        
        print(fetchMoviesURL)
        
        let (data, urlResponse) = try await URLSession.shared.data(from: fetchMoviesURL)
        
        guard let response = urlResponse as? HTTPURLResponse, response.statusCode == 200 else {
            throw NetworkError
                .badURLResponse(
                    underlyingError: NSError(
                        domain: "DataFetcher",
                        code: (urlResponse as? HTTPURLResponse)?.statusCode ?? -1,
                        userInfo: [NSLocalizedDescriptionKey: "Invalid HTTP Response"]
                    )
                )
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        var movies = try decoder.decode(APIOBject.self, from: data).results
        Constants.addPosterPath(to: &movies)
        return movies
        
    }
    
    private func buildURL(media:String, type:String) throws -> URL? {
        guard let baseURL = tmdbBaseURL else {
            throw NetworkError.missingConfig
        }
        guard let apiKey = tmdbAPIKey else {
            throw NetworkError.missingConfig
        }
        
        var path:String
        
        if type == "trending" {
            path = "3/\(type)/\(media)/day"
        } else if type == "top_rated" || type == "upcoming" {
            path = "3/\(media)/\(type)"
        } else if type == "search" {
            path = "3/\(type)/\(media)"
        } else {
            throw NetworkError.urlBuildFailed
        }
        
        guard let url = URL(string: baseURL)?
            .appending(path: path)
            .appending(queryItems: [
                URLQueryItem(name: "api_key", value: apiKey)
            ]) else {
            throw NetworkError.urlBuildFailed
        }
        
        return url
    }
}
