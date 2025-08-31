//
//  PreviewView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 25/05/25.
//

import SwiftUI

struct PreviewView: View {
    @ObservedObject var vm : PreviewVM
    var playVideo : Bool
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            TrailerPlayerView(videoUrl: vm.movie.trailers.first?.videoURL, playVideo: .constant(playVideo))
            VStack{
                HStack{
                    VStack(alignment: .leading ,spacing: 0){
                        Text(vm.movie.name)
                            .bold(true)
                            .font(.largeTitle)
                        Spacer()
                    }
                    Spacer()
                }
                HStack{
                    ForEach(0..<vm.movie.category.count){catIndex in
                        let category = vm.movie.category[catIndex]
                        HStack{
                            Text(category)
                                .font(.footnote)
                            if catIndex != vm.movie.category.count-1{
                                Image(systemName: "circle.fill")
                                    .font(.system(size: 3))
                            }
                        }
                    }
                }
                HStack{
                    Spacer()
                    SmallVerticalButton(text: "My-List", isOnImage: "checkmark", isOffImage: "plus",isOn: true, color : vm.movie.accentColor){
                        // action of button
                    }
                    Spacer()
                    Button(action: {}, label: {
                        HStack{
                        Image(systemName: "arrowtriangle.right.fill")
                        Text("play")
                            .fontWeight(.heavy)
                    
                }
                        .padding(.vertical ,12)
                        .padding(.horizontal ,26)
                        .border(vm.movie.accentColor , width: 1)
                    })
                    Spacer()
                    SmallVerticalButton(text: "Info", isOnImage: "info.circle", isOffImage: "info.circle", isOn: true , color : vm.movie.accentColor)
                    Spacer()
                }
                
            }
        }
        .foregroundColor(vm.movie.accentColor)
    }
}

#Preview {
    PreviewView(vm : PreviewVM(movie: exampleMovie1), playVideo: true)
}
