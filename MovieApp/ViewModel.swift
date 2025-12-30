//
//  ViewModel.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 29/12/2025.
//

import Foundation


// @Observable allow ui to modify in any data changes
@MainActor
@Observable
class ViewModel {
    enum FetchStatus {
        case notStarted
        case fetching
        case success
        case failed(underlyingError: Error)
    }
    
    private(set) var homeStatus: FetchStatus = .notStarted
    private(set) var videoIdStatus: FetchStatus = .notStarted
    
    
    private let dataFetcher = DataFetcher()
    var trendingMovies: [Movie] = []
    var trendingTV: [Movie] = []
    var topRatedMovies: [Movie] = []
    var topRatedTV: [Movie] = []
    var heroMovie = Movie.previewMovies[0]
    var videoId = ""
    
    func getMovies() async {
        homeStatus = .fetching
        if trendingMovies.isEmpty {
            
            do {
                async let tMovies = dataFetcher
                    .fetchMovies(for: "movie", by: "trending")
                async let tTV = dataFetcher.fetchMovies(for: "tv", by: "trending")
                async let tRMovies = dataFetcher.fetchMovies(for: "movie", by: "top_rated")
                async let tRTV = dataFetcher.fetchMovies(for: "tv", by: "top_rated")
                
                trendingMovies = try await tMovies
                trendingTV = try await tTV
                topRatedMovies = try await tRMovies
                topRatedTV = try await tRTV
                
                if let movie = trendingMovies.randomElement() {
                    heroMovie = movie
                }
                
                homeStatus = .success
            } catch {
                print(error)
                homeStatus = .failed(underlyingError: error)
            }
        } else {
            homeStatus = .success
        }
    }
    
    func getVideoId(for movie: String) async {
        videoIdStatus = .fetching
        
        do {
            videoId = try await dataFetcher.fetchVideoId(for: movie)
            videoIdStatus = .success
        } catch {
            print(error)
            videoIdStatus = .failed(underlyingError: error)
        }
    }
}
