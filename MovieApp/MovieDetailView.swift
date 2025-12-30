//
//  MovieDetailView.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 29/12/2025.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    var movieName: String {
        return (movie.name ?? movie.title) ?? ""
    }
    
    let viewModel = ViewModel()
    
    
    var body: some View {
        GeometryReader { geometry in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height
                    )
            case .success:
                ScrollView {
                    LazyVStack (alignment: .leading) {
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3,contentMode: .fit)
                           
                        
                        HStack {
                            AsyncImage(url: URL(string: movie.posterPath ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .frame(
                                width: 100,
                                height: 150
                            )
                            
                            VStack(alignment: .leading) {
                                Text(movieName)
                                    .bold()
                                    .font(.title2)
                                    .padding(.horizontal, 10)
                                
                                Text(movie.overview ?? "")
                                    .padding(5)
                                    .padding(.horizontal, 10)
                                    .font(.subheadline)
                            }
                        }
                        .padding()
                        
                    }
                }
                
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
        }
        .task {
            await viewModel.getVideoId(for: movieName)
        }
    }
}

#Preview {
    MovieDetailView(movie: Movie.previewMovies[0])
}
