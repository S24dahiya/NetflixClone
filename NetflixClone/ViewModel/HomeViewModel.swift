//
//  HomeViewModel.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import Foundation
class HomeViewModel: ObservableObject {
    @Published var movies: [String : [Movie]] = [:]
    public var allCategories: [String] {
        return movies.keys.map({String($0)})
    }
    public var allGenre: [HomeGenre] = [.AllGenre,.Action,.Comedy,.Thriller,.Horror]
    public func getMovie(forCat cat : String, andHomeRow homeRow : HomeTopRow , andGenre genre : HomeGenre) ->[Movie] {
        switch homeRow {
        case .home:
            return movies[cat] ?? []
        case .movies:
            return (movies[cat] ?? []).filter({($0.movieType == .movie) && ($0.genre == genre) })
        case .tvShows:
            return (movies[cat] ?? []).filter({($0.movieType == .tvShow) && ($0.genre == genre) })
        case .myList:
            return movies[cat] ?? []
        }
    }
    init(){
        setUpMovies()
    }
    func setUpMovies(){
        movies["Treading now"] = exampleMovie
        movies["Stand up"] = exampleMovie.shuffled()
        movies["New-release"] = exampleMovie.shuffled()
        movies["Watch-it-again"] = exampleMovie.shuffled()
        movies["Sci-fi"] = exampleMovie.shuffled()
    }
}
