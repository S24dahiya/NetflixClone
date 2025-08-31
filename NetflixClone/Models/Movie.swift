//
//  Movie.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import Foundation
import SwiftUI
struct Movie : Identifiable{
    var id : String
    var name : String
    var thumbnailURL : URL
    var category : [String]
    var genre : HomeGenre = .AllGenre
    var year : Int
    var rating : String
    var movieType : MovieType{
        return episode == nil ? .movie : .tvShow
    }
    var episode : [Episode]?
    var noOfSeasons : Int?
    var creators : String
    var casts : String
    var accentColor : Color = .white
    var moreLikeThisMovies : [Movie]
    var trailers : [Trailer]
    var previewImageName : String
    var previewVideoURL : URL?
    var promotionalHeadline : String?
    var currentEpisode : CurrentEpisodeInfo?
    var defaultEpsiode : CurrentEpisodeInfo
    var noOfSeasonsDisplay : String{
        if let num = noOfSeasons{
            if num == 1{
                return "1 Season"
            }
            else{
                return "\(num) Seasons"
            }
        }
        return ""
    }
    var epsiodeInfoDispaly : String{
        if let current = currentEpisode{
            return " S\(current.season):E\(current.epsiode) \(current.episodeName)"
        }
        else{
            return " S\(defaultEpsiode.season):E\(defaultEpsiode.epsiode) \(defaultEpsiode.episodeName)"
        }
    }
    var epsoideDescriptionDisplay : String{
        if let current = currentEpisode{
            return current.description
        }
        else{
            return defaultEpsiode.description
        }
    }
}

struct CurrentEpisodeInfo : Hashable , Equatable{
    var episodeName : String
    var description : String
    var season : Int
    var epsiode : Int
    
}

enum MovieType: String {
    case movie
    case tvShow
}
