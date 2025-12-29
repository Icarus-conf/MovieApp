//
//  HomeView.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 28/12/2025.
//

import SwiftUI

struct HomeView: View {
        
    let viewModel = ViewModel()
    @State private var movieDetailPath = NavigationPath()
    
    
    var body: some View {
        NavigationStack(path: $movieDetailPath) {
            GeometryReader { geo in
                ScrollView(.vertical) {
                    switch viewModel.homeStatus {
                    case .notStarted:
                        EmptyView()
                    case .fetching:
                        ProgressView()
                            .frame(
                                width: geo.size.width,
                                height: geo.size.height
                            )
                    case .success:
                        LazyVStack {
                            AsyncImage(
                                url: URL(string: viewModel.heroMovie.posterPath ?? "")
                            ){ image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .overlay{
                                        LinearGradient(
                                            stops: [
                                                Gradient
                                                    .Stop(color: .clear, location: 0.8),
                                                Gradient
                                                    .Stop(
                                                        color: .gradient,
                                                        location: 1
                                                    )],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    }
                            } placeholder: {
                                ProgressView()
                                
                            }
                            .frame(width: geo.size.width, height: geo.size.height * 0.8)
                            
                            HStack {
                                Button{
                                    movieDetailPath.append(viewModel.heroMovie)
                                } label: {
                                    Text(Constants.playString)
                                        .ghostButton()
                                }
                                
                                Button{
                                    
                                } label: {
                                    Text(Constants.downloadString)
                                        .ghostButton()
                                }
                            }
                            
                            HorizontalListView(
                                header: Constants.trendingString,
                                movies: viewModel.trendingMovies
                            ){ movie in
                                movieDetailPath.append(movie)
                            }
                            HorizontalListView(
                                header: Constants.trendingTvString,
                                movies: viewModel.trendingTV
                            ){ movie in
                                movieDetailPath.append(movie)
                            }
                            HorizontalListView(
                                header: Constants.topRatedMovieString,
                                movies: viewModel.topRatedMovies
                            ){ movie in
                                movieDetailPath.append(movie)
                            }
                            HorizontalListView(
                                header: Constants.topRatedTvString,
                                movies: viewModel.topRatedTV
                            ){ movie in
                                movieDetailPath.append(movie)
                            }
                            
                        }
                    
                    case .failed(let error):
                        Text("Error: \(error.localizedDescription)")
                    }
                }
                .task {
                    await viewModel.getMovies()
                }
                .navigationDestination(for: Movie.self){ movie in
                    MovieDetailView(movie: movie)
                }
            }
        }
        
    }
}

#Preview {
    HomeView()
}
