//
//  MovieDetailView.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 29/12/2025.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                LazyVStack (alignment: .leading) {
                    AsyncImage(url: URL(string: movie.posterPath ?? "")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height * 0.8
                    )
                    
                    Text((movie.title ?? movie.name) ?? "")
                        .bold()
                        .font(.title2)
                        .padding(.horizontal, 10)
                    
                    Text(movie.overview ?? "")
                        .padding(5)
                        .padding(.horizontal, 10)
                        .font(.subheadline)
                        
                }
            }
        }
    }
}

#Preview {
    MovieDetailView(movie: Movie.previewMovies[0])
}
