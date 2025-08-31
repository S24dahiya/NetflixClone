//
//  PreviewVM.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 25/05/25.
//

import Foundation
class PreviewVM : ObservableObject{
    var movie : Movie
    init(movie: Movie) {
        self.movie = movie
    }
}
