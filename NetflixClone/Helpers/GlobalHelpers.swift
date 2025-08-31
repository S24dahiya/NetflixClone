//
//  GlobalHelpers.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import Foundation
import SwiftUI

var exampleVideoURL = URL(string: "https://embed-ssl.wistia.com/deliveries/cc8402e8c16cc8f36d3f63bd29eb82f99f4b5f88/accudvh5jy.mp4")! //https://embed-ssl.wistia.com/deliveries/cc8402e8c16cc8f36d3f63bd29eb82f99f4b5f88/accudvh5jy.mp4
//https://apivideo-demo.s3.amazonaws.com/hello.mp4
var exampleImageURL = URL(string: "https://picsum.photos/200/306")!
let exampleTrailer1 = Trailer( name: "Season - 3", videoURL: exampleVideoURL, thumbnailImageURL: exampleImageURL)
let exampleTrailer2 = Trailer( name: "Season - 3", videoURL: exampleVideoURL, thumbnailImageURL: exampleImageURL)
let exampleTrailer3 = Trailer( name: "Season - 3", videoURL: exampleVideoURL, thumbnailImageURL: exampleImageURL)
let exampleTrailers = [exampleTrailer1,exampleTrailer2,exampleTrailer3]

let episode1 = Episode(
    name: "Beginnings and Endings",
    season: 1,
    episodeNumber: 1,
    ThumbnailImageURLString: "https://picsum.photos/300/102",
    description: "Six months after the disappearances, the police form a task force. In 2052, Jonas learns that most of Winden perished in an apocalyptic event.",
    length: 53,
    videoURL: exampleVideoURL
)

let episode2 = Episode(
    name: "Dark Matter",
    season: 1,
    episodeNumber: 2,
    ThumbnailImageURLString: "https://picsum.photos/300/103",
    description: "Clausen and Charlotte interview Regina. The Stranger takes Hannah to 1987, where Claudia has an unnerving encounter and Egon visits an old nemesis.",
    length: 54,
    videoURL: exampleVideoURL
)

let episode4 = Episode(
    name: "Ghosts",
    season: 2,
    episodeNumber: 3,
    ThumbnailImageURLString: "https://picsum.photos/300/104",
    description: "In 1954, a missing Helge returns, but he'll only speak to Noah. In 1987, Claudia brings the time machine to Tannhaus, and Egon questions Ulrich again.",
    length: 56,
    videoURL: exampleVideoURL
)
let episode5 = Episode(
    name: "Ghosts",
    season: 2,
    episodeNumber: 3,
    ThumbnailImageURLString: "https://picsum.photos/300/104",
    description: "In 1954, a missing Helge returns, but he'll only speak to Noah. In 1987, Claudia brings the time machine to Tannhaus, and Egon questions Ulrich again.",
    length: 56,
    videoURL: exampleVideoURL
)
let episode6 = Episode(
    name: "Ghosts",
    season: 2,
    episodeNumber: 3,
    ThumbnailImageURLString: "https://picsum.photos/300/104",
    description: "In 1954, a missing Helge returns, but he'll only speak to Noah. In 1987, Claudia brings the time machine to Tannhaus, and Egon questions Ulrich again.",
    length: 56,
    videoURL: exampleVideoURL
)
let episode3 = Episode(
    name: "Ghosts",
    season: 1,
    episodeNumber: 3,
    ThumbnailImageURLString: "https://picsum.photos/300/104",
    description: "In 1954, a missing Helge returns, but he'll only speak to Noah. In 1987, Claudia brings the time machine to Tannhaus, and Egon questions Ulrich again.",
    length: 56,
    videoURL: exampleVideoURL
)

let episodes = [episode1, episode2, episode3 , episode4 , episode5 , episode6]



let exampleMovie1 = Movie(id: UUID().uuidString, name:"Dark" , thumbnailURL: URL(string : "https://picsum.photos/200/300")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA" , episode: episodes, noOfSeasons: 2,creators : "Shivam " ,casts : "Raj , shiv , may , juner , july" ,accentColor : Color.blue, moreLikeThisMovies: [exampleMovie2,exampleMovie3,exampleMovie4,exampleMovie5,exampleMovie6 , exampleMovie7],trailers: exampleTrailers, previewImageName: "darkPreview", previewVideoURL : exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1 )
let exampleMovie2 = Movie(id: UUID().uuidString, name:"Day" , thumbnailURL: URL(string : "https://picsum.photos/200/300/")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA", noOfSeasons: 2 ,creators : "Shivam " ,casts : "Raj , shiv , may , juner , july" ,moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "ozarkPreview", previewVideoURL : exampleVideoURL, promotionalHeadline : "Best rated show", defaultEpsiode: exampleEpsiodeInfo1)
let exampleMovie3 = Movie(id: UUID().uuidString, name:"Sun" , thumbnailURL: URL(string : "https://picsum.photos/200/301")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA", noOfSeasons: 3,creators : "Shivam " ,casts : "Raj , shiv , may , juner , july" ,moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "dirtyJohnPreview", previewVideoURL : exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
let exampleMovie4 = Movie(id: UUID().uuidString, name:"God" , thumbnailURL: URL(string : "https://picsum.photos/200/302")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA", noOfSeasons: 4,creators : "Shivam " ,casts : "Raj , shiv , may , juner , july" ,moreLikeThisMovies: [],trailers: exampleTrailers, previewImageName: "travelersPreview", previewVideoURL : exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
let exampleMovie5 = Movie(id: UUID().uuidString, name:"War" , thumbnailURL: URL(string : "https://picsum.photos/200/303")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA", noOfSeasons: 5, creators : "Shivam " ,casts : "Raj , shiv , may , juner , july",moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "arrestedDevPreview", previewVideoURL : exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
let exampleMovie6 = Movie(id: UUID().uuidString, name:"End" , thumbnailURL: URL(string : "https://picsum.photos/200/304")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA" , noOfSeasons: 6 , creators : "Shivam " ,casts : "Raj , shiv , may , juner , july",moreLikeThisMovies: [],trailers: exampleTrailers, previewImageName: "whiteLinesPreview", previewVideoURL : exampleVideoURL, promotionalHeadline : "watch season 6 Now", defaultEpsiode: exampleEpsiodeInfo1)

let exampleMovie7 = Movie(id: UUID().uuidString, name:"Start" , thumbnailURL: URL(string : "https://picsum.photos/200/305")!, category: ["Treading now", "Stand up","New-release", "Sci-fi"], year : 2020 , rating : "TV-MA" , noOfSeasons: 6 , creators : "Shivam " ,casts : "Raj , shiv , may , juner , july",moreLikeThisMovies: [],trailers: exampleTrailers, previewImageName: "ozarkPreview", previewVideoURL : exampleVideoURL, promotionalHeadline : "watch season 6 Now", defaultEpsiode: exampleEpsiodeInfo1 )

var exampleMovie : [Movie] { [exampleMovie1,exampleMovie2,exampleMovie3,exampleMovie4,exampleMovie5,exampleMovie6].shuffled() }
let exampleEpsiodeInfo1 = CurrentEpisodeInfo(episodeName: "The End", description: "It's come to an end!. The whole world nshould witness the end of the world. After all these years of carelesness will reachj to its conculsion . Whether beleive it or not but it's over for all of us ", season: 2, epsiode: 3)

extension LinearGradient{
    static let blackOpacityGradient = LinearGradient(gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.95)]),
        startPoint: .top,
        endPoint: .bottom)
}
extension String {
    func widthOfString(usingFont font: UIFont) -> CGFloat {
        let fontAttributes = [NSAttributedString.Key.font : font]
        let size = self.size(withAttributes: fontAttributes)
        return size.width
    }
}
extension View{
    @ViewBuilder func isHidden(_ hidden : Bool , remove : Bool  = false) -> some View{
        if hidden{
            if !remove{
                self.hidden()
            }
        }
            else{
                self
            }
    }
}
