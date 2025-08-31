//
//  TrailerList.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import SwiftUI

struct TrailerList: View {
    var trailers : [Trailer]
    let screen = UIScreen.main.bounds
    var body: some View {
        VStack{
            ScrollView {
                ForEach(trailers){ trailer in
                    VStack (alignment: .leading){
                        VideoPreviewImage(imageURL: trailer.thumbnailImageURL, videoURL: trailer.videoURL)
                            .frame(width: screen.width)
                        Text(trailer.name)
                            .font(.headline)
                    }
                    .foregroundColor(.white)
                    .padding(.bottom , 10)
                }
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        TrailerList(trailers: exampleTrailers)
    }
}
