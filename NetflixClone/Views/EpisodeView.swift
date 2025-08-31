//
//  EpisodeView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import SwiftUI

struct EpisodeView: View {
    var episodes: [Episode]
     @Binding var showSeasonPicker : Bool
    @Binding var selectedSeason : Int
    
    func getEpisode (forSeason season : Int) ->[Episode] {
        return episodes.filter { $0.season == season }
    }
    var body: some View {
        VStack(spacing : 14){
            HStack{
                Button(action: {
                    showSeasonPicker = true
                }, label: {
                    Group{
                        Text("Season \(selectedSeason)")
                        Image(systemName: "chevron.down")
                        Spacer()
                    }
                    .font(.system(size : 16))
                })
            }
            ForEach(getEpisode(forSeason: selectedSeason)) { episode in
                VStack(alignment: .leading){
                    HStack{
                        VideoPreviewImage(imageURL: episode.thumbnailURL, videoURL: episode.videoURL)
                            .frame(width: 120 , height : 70)
                            .clipped()
                        VStack(alignment: .leading) {
                            Text("\(episode.episodeNumber).\(episode.name)")
                            Text("\(episode.length)")
                                .font(.system(size : 12))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "arrow.down.to.line.alt")
                            .font(.system(size: 20))
                    }
                    Text(episode.description)
                        .font(.system(size: 13))
                        .lineLimit(3)
                        
                }
                .padding(.bottom , 10)
            }
            Spacer()
        }
        .foregroundColor(.white)
        .padding(.horizontal , 10)
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        EpisodeView(episodes : episodes , showSeasonPicker: .constant(false) , selectedSeason: .constant(1))
    }
}
