//
//  CommingSoonVM.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import Foundation
class CommingSoonVM : ObservableObject {
    @Published var movies :[Movie] = []
    init(){
        self.movies = generateMovies(20)
    }
}
