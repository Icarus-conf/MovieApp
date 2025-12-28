//
//  HomeView.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 28/12/2025.
//

import SwiftUI

struct HomeView: View {
    var heroTestTitle = Constants.testTitleURL
    
    let viewModel = ViewModel()
    
    
    var body: some View {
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
                        AsyncImage(url: URL(string: heroTestTitle)){ image in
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
                        )
                        HorizontalListView(
                            header: Constants.trendingTvString,
                            movies: viewModel.trendingTV
                        )
                        HorizontalListView(
                            header: Constants.topRatedMovieString,
                            movies: viewModel.topRatedMovies
                        )
                        HorizontalListView(
                            header: Constants.topRatedTvString,
                            movies: viewModel.topRatedTV
                        )
                        
                    }
                case .failed(let error):
                    Text("Error: \(error.localizedDescription)")
                }
            }
            .task {
                await viewModel.getMovies()
            }
        }
    }
}

#Preview {
    HomeView()
}
