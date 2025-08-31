//
//  TopMoviePreview.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import SwiftUI
import Kingfisher

struct TopMoviePreview: View {
    var movie : Movie
    func isCategoryLast(_cat : String)->Bool{
        let catCount = movie.category.count
        if let index = movie.category.firstIndex(of: _cat) {
            if index + 1 != catCount {
                return false
            }
        }
        return true
    }
    var body: some View {
        ZStack{
            KFImage(movie.thumbnailURL)
                .resizable()
                .scaledToFill()
                .clipped()
            VStack {
                Spacer()
                HStack{
                    ForEach(movie.category , id: \.self){category in
                        HStack{
                            Text(category)
                                .font(.footnote)
                            if !isCategoryLast(_cat: category){
                                Image(systemName: "circle.fill")
                                    .foregroundColor(.blue)
                                    .font(.system(size:6))
                            }
                        }
                    }
                }
                
                HStack {
                    Spacer()
                    SmallVerticalButton(text:"My List", isOnImage: "checkmark", isOffImage: "plus", isOn: true){
                        // put action later
                    }
                    Spacer()
                    PlayButtonView(text: "Play", imageName: "play.fill")
                        .frame(width: 120)
                    Spacer()
                    SmallVerticalButton(text: "Info", isOnImage:"info.circle", isOffImage: "info.circle", isOn: true) {
                        //
                    
                    }
                    Spacer()
                }
            }
            .background(LinearGradient.blackOpacityGradient)
            .padding(.top, 250)
        }
        .foregroundColor(.white)
    }
}

#Preview {
    TopMoviePreview(movie : exampleMovie1)
}
