//
//  Episopde.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 15/05/25.
//

import Foundation

struct Episode: Identifiable {
    var id = UUID().uuidString
    var name : String
    var season : Int
    var episodeNumber : Int
    var ThumbnailImageURLString : String
    var description : String
    var length : Int
    var videoURL : URL
    var thumbnailURL : URL{
        return URL(string : ThumbnailImageURLString)!
    }
    
    
}
