//
//  MoviePreviewCell.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import SwiftUI
import Kingfisher
struct MoviePreviewCell: View {
    var movie : Movie
    let colors : [Color] = [.red,.blue,.green,.yellow,.orange , .gray]
    var body: some View {
        ZStack(alignment: .bottom) {
            KFImage(movie.thumbnailURL)
                .resizable()
                .scaledToFit()
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(lineWidth: 3.0)
                        .foregroundColor(colors.randomElement())
                )
            Image(movie.previewImageName)
                .resizable()
                .scaledToFit()
                .offset(y: -10)
                .frame(height: 65)
        }
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        MoviePreviewCell(movie: exampleMovie2)
            .frame(width: 200 , height: 200)
    }
}
