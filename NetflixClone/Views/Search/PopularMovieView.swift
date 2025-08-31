//
//  PopularMovieView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 22/05/25.
//

import SwiftUI
import Kingfisher
struct PopularMovieView: View {
    var movie :Movie
    @Binding var movieDetailToShow : Movie?
    var body: some View {
        GeometryReader { proxy in
            HStack {
                KFImage(movie.thumbnailURL)
                    .resizable()
                    .frame(width: proxy.size.width / 3)
                    .padding(.leading , 3)
                Text(movie.name)
                Spacer()
                Button(action: {}, label: {
                    Image(systemName: "arrowtriangle.right.fill")
                })
                .padding(.trailing , 20)
                
            }
            .onTapGesture {
                self.movieDetailToShow = movie
            }
            .foregroundColor(.white)
        }
    }
}

#Preview {
    ZStack {
        Color.black
            .ignoresSafeArea(.all)
        PopularMovieView(movie: exampleMovie1, movieDetailToShow: .constant(nil))
            .frame(height: 75)
    }
}
