//
//  CommingSoonRow.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import SwiftUI
import Kingfisher
import AVKit
struct CommingSoonRow: View {
    var movie : Movie
    @Binding var MovieDetailToShow : Movie?
    let screen  = UIScreen.main.bounds
    var  player : AVPlayer{
        AVPlayer(url : URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4")!)
    }
    var body: some View {
        VStack{
            VideoPlayer(player: player)
                .frame(height: 200)
            VStack{
                HStack{
                    KFImage(movie.thumbnailURL)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width : screen.size.width / 3 , height : 75)
                        .clipped()
                    Spacer()
                    Button(action: {
                        MovieDetailToShow = movie
                    }, label: {
                        VStack(spacing : 6){
                            Image(systemName: "bell")
                                .font(.title3)
                            Text("Remind Me")
                        }
                    })
                    .padding(.horizontal , 10)
                    
                    Button(action: {}, label: {
                        VStack(spacing : 6){
                            Image(systemName: "info.circle")
                                .font(.title3)
                            Text("Info")
                        }
                    })
                    .padding(.horizontal , 10)
                    
                    
                }
                .font(.caption)
                VStack(alignment:.leading){
                    Text(movie.name)
                        .font(.title2)
                        .bold()
                    Text(movie.epsoideDescriptionDisplay)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            }
            .foregroundStyle(.white)
            
        }
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        CommingSoonRow(movie: exampleMovie1, MovieDetailToShow: .constant(nil))
    }
}
