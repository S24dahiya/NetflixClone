//
//  StandardHomeMovie.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import SwiftUI
import Kingfisher

struct StandardHomeMovie: View {
    var movie : Movie
    var body: some View {
        GeometryReader { proxy in 
            KFImage(movie.thumbnailURL)
                .resizable()
                .scaledToFill()
                .aspectRatio(contentMode: .fill)
                .frame(width: proxy.size.width, height: proxy.size.height)
                .clipped()
        }
    }
}

#Preview {
    StandardHomeMovie(movie: exampleMovie1)
}
