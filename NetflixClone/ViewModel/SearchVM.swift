//
//  SearchVM.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 21/05/25.
//

import Foundation
class SearchVM : ObservableObject{
    @Published var isLoading = false
    @Published var viewState : ViewState = .ready
    @Published var popularMovies : [Movie] = []
    @Published var searchResults : [Movie] = []
    @Published var isShowingPopularMovies : Bool = true
    public func updateSearchResults(with text : String){
        setViewState(to: .loading)
        if text.count>0{
            isShowingPopularMovies = false
            getSearchResults(forText: text)
        }else{
            isShowingPopularMovies = true
            
        }
        
    }
    private func getPopularMovie(){
        self.popularMovies = generateMovies(40)
    }
    private func getSearchResults(forText text : String){
        DispatchQueue.main.asyncAfter(deadline: .now() + 2){
            let hasResult = Int.random(in : 0...3)
            if hasResult == 0{
                self.searchResults = []
                self.setViewState(to: .empty)
            }
            else{
                let movies = generateMovies(21)
                self.searchResults = movies
                self.setViewState(to: .ready)
            }
        }
    }
    private func setViewState(to state : ViewState){
        DispatchQueue.main.async {
            self.viewState = state
            self.isLoading = state == .loading
        }
    }
    init(){
        getPopularMovie()
    }
}
enum ViewState{
    case empty
    case loading
    case ready
    case error
    
}
