//
//  SwiftUIVideoView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import SwiftUI
import AVKit
struct SwiftUIVideoView: View {
    var url : URL
    private var player: AVPlayer {
        AVPlayer(url : url)
    }
    var body: some View {
        VideoPlayer(player : player)
    }
}

#Preview {
    SwiftUIVideoView(url : exampleVideoURL)
}
