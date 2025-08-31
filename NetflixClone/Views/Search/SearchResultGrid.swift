//
//  SearchResultGrid.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 22/05/25.
//

import SwiftUI

struct SearchResultGrid: View {
    var movies : [Movie]
    @Binding var movieDetailsToShow : Movie?
    let columns : [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        LazyVGrid(columns: columns , spacing : 10){
            ForEach(movies , id : \.id){ movie in
                StandardHomeMovie(movie: movie)
                    .frame(height: 150)
                    .onTapGesture {
                        self.movieDetailsToShow = movie
                    }
                
            }
        }
    }
}

#Preview {
    SearchResultGrid(movies : generateMovies(20), movieDetailsToShow: .constant(nil))
}
