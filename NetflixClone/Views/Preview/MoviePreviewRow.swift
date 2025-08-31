//
//  MoviePreviewRow.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import SwiftUI

struct MoviePreviewRow: View {
    var movies : [Movie]
    @Binding  var showPreviewFullScreen : Bool
    @Binding  var PreviewStartingIndex : Int
    var body: some View {
        VStack(alignment: .leading) {
            Text("Previews")
                .font(.title3)
                .bold()
                .padding(.leading , 6)
            ScrollView(.horizontal , showsIndicators: false , content: {
                LazyHStack{
                    ForEach(0..<movies.count) { movieIndex in
                        let movie = self.movies[movieIndex]
                        MoviePreviewCell(movie: movie)
                            .frame(width: 125, height: 200)
                            .padding(.trailing , 20)
                            .onTapGesture(perform:  {
                                PreviewStartingIndex = movieIndex
                                showPreviewFullScreen = true
                            })
                    }
                }
            })
          
        }.foregroundColor(.white)
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        MoviePreviewRow(movies: exampleMovie , showPreviewFullScreen: .constant(false), PreviewStartingIndex: .constant(0))
    }
}
