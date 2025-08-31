//
//  Trailer.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import Foundation

struct Trailer: Identifiable , Hashable{
    var id : String = UUID().uuidString
    var name : String
    var videoURL : URL
    var thumbnailImageURL : URL
}
