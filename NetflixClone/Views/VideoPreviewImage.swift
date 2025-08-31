//
//  VideoPreviewImage.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import SwiftUI
import Kingfisher

struct VideoPreviewImage: View {
    var imageURL : URL
    var videoURL : URL
    @State  private var showingVideoPlayer : Bool = false
    var body: some View {
        ZStack{ 
            KFImage(imageURL)
                .resizable()
                .aspectRatio(contentMode: .fill)
            Button(action: {
                showingVideoPlayer = true
            }, label: {
                Image(systemName: "play.circle")
                    .foregroundColor(.white)
                    .font(.system(size: 40))
            })
            .sheet(isPresented: $showingVideoPlayer, content: {
                SwiftUIVideoView(url: videoURL)
            })
        }
    }
}

#Preview {
    VideoPreviewImage(imageURL: exampleImageURL, videoURL: exampleVideoURL)
}
