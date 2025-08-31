//
//  MovieDetail.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 14/05/25.
//

import SwiftUI

struct MovieDetail: View {
    var movie : Movie
    let screen = UIScreen.main.bounds
    @State private var showSeasonPicker = false
    @State private var selectedSeason : Int = 1
    @Binding var movieDetailsToShow : Movie?
    var body: some View {
        ZStack{
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack{
                HStack {
                    Spacer()
                    Button(action: {
                        movieDetailsToShow = nil
                    }, label: {
                        Image(systemName: "xmark.circle")
                            .font(.system(size: 28))
                    })
                }
                .padding(.horizontal, 22)
                ScrollView(.vertical, showsIndicators: false){
                    StandardHomeMovie(movie: movie)
                        .frame(width : screen.width / 2.5 , height: 300)
                    MovieInfoSubHeadline(movie : movie)
                    if movie.promotionalHeadline != nil {
                        Text(movie.promotionalHeadline!)
                            .bold()
                            .font(.headline)
                    }
                    PlayButtonView(text:"Play", imageName: "play.fill" , backgroundColor: Color.red){
                        
                    }
                    CurrentEpisodeInformation(movie : movie)
                    CastInfo(movie : movie)
                    HStack(spacing : 60){
                        SmallVerticalButton(text:"My List", isOnImage: "checkmark", isOffImage:"plus", isOn: true){
                            
                        }
                        SmallVerticalButton(text:"Rate", isOnImage: "hand.thumbsup.fill", isOffImage:"hand.thumbsup", isOn: true){
                            
                        }
                        SmallVerticalButton(text:"Share", isOnImage: "square.and.arrow.up", isOffImage:"square.and.arrow.up", isOn: true){
                            
                        }
                        Spacer()
                    }.padding(.leading , 10)
//                    CustomTabSwitcher()
                    CustomTabSwitcher(tabs : [.episode , .trailers , .moretab], movie: movie, showSeasonPicker: $showSeasonPicker, selectedSeason: $selectedSeason)
                    
                }
                .padding(.horizontal , 20)
                Spacer()
                
            }
            .foregroundColor(.white)
            if showSeasonPicker {
                Group{
                    Color.black.opacity(0.9)
                    VStack(spacing : 40){
                        Spacer()
                        ForEach(0..<(movie.noOfSeasons ?? 0)){season in
                            Button(action: {
                                self.selectedSeason = season+1
                                self.showSeasonPicker = false
                            }, label: {
                                Text("Season \(season+1)")
                                    .foregroundColor(selectedSeason == season+1 ? .white : .gray)
                                    .bold()
                                    .font(selectedSeason == season+1 ? .title : .title2)
                            })
                        }
                        
                        Spacer()
                        Button(action: {
                            showSeasonPicker.toggle()
                        }, label: {
                            Image(systemName: "x.circle.fill")
                                .font(.system(size: 40))
                                .scaleEffect(x : 1.1)
                            
                        })
                        .padding(.bottom ,30)
                        
                    }.foregroundColor(.white)
                }
                .edgesIgnoringSafeArea(.all)
            }
        }
    }
    
}

#Preview {
    MovieDetail(movie : exampleMovie1 , movieDetailsToShow: .constant(nil))
}

struct MovieInfoSubHeadline: View {
    var movie : Movie
    var body: some View {
        HStack(spacing : 20){
            Image(systemName:"hand.thumbsup.fill")
                .foregroundColor(.white)
            Text(String(movie.year))
            RatingView(rating : movie.rating)
            Text(movie.noOfSeasonsDisplay)
        }
    }
}

struct RatingView: View {
    var rating : String
    var body: some View {
        
        ZStack {
            Color.gray
            Text(rating)
                .font(.system(size: 12))
        }
        .frame(width : 50 , height: 20)
    }
}

struct CastInfo: View {
    var movie : Movie
    var body: some View {
        VStack(spacing : 3){
            HStack{
                Text("Casts : \(movie.casts)")
                Spacer()
            }
            HStack{
                Text("Creator : \(movie.creators)")
                Spacer()
            }
        }
        .font(.caption)
        .foregroundColor(.gray)
        .padding(.vertical , 10)
    }
}

struct CurrentEpisodeInformation: View {
    var movie : Movie
    var body: some View {
        Group{
            HStack {
                Text(movie.epsiodeInfoDispaly)
                    .bold()
                Spacer()
            }
            .padding(.vertical , 4)
            HStack {
                Text(movie.epsoideDescriptionDisplay)
                    .font(.subheadline)
                Spacer()
            }
        }
    }
}

