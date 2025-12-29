//
//  HorizontalListView.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 28/12/2025.
//

import SwiftUI

struct HorizontalListView: View {
    let header : String
    let movies : [Movie]
    let onSelect : (Movie) -> Void
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(header)
                .font(.title)
            
            ScrollView(.horizontal){
                LazyHStack {
                    ForEach(movies){ movie in
                        AsyncImage(url: URL(string: movie.posterPath ?? "")){image in
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 200)
                        .onTapGesture {
                            onSelect(movie)
                        }
                    }
                }
            }
        }
        .frame(height: 250)
        .padding(10)
        
    }
}

#Preview {
    HorizontalListView(
        header: Constants.trendingString,
        movies: Movie.previewMovies
    ){ movie in
        
    }
}
