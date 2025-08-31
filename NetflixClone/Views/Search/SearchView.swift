//
//  SearchView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 21/05/25.
//

import SwiftUI

struct SearchView: View {
    @ObservedObject var vm = SearchVM()
    @State private var searchText: String = ""
    @State private var movieDetailsToShow : Movie? = nil
    var body: some View {
        let searchTextBinding = Binding{
            return searchText
        }set: {
            searchText = $0
            vm.updateSearchResults(with: $0)
        }
        return ZStack{
            Color.black
                .edgesIgnoringSafeArea(.all)
            VStack{
                SearchBar(text: searchTextBinding , isLoading: $vm.isLoading)
                ScrollView{
                    if vm.isShowingPopularMovies{
                        VStack {
                            HStack {
                                Text("Popular Searches")
                                    .bold()
                                    .font(.title3)
                                    .padding(.leading , 12)
                                Spacer()
                            }
                            LazyVStack(){
                                ForEach(vm.popularMovies , id : \.self.id){ movie in
                                    PopularMovieView(movie: movie, movieDetailToShow: $movieDetailsToShow)
                                        .frame(height: 75)
                                }
                            }
                        }
                    }
                    if vm.viewState == .empty{
                        Text("Your search did not have any results")
                            .bold()
                            .padding(.top , 50)
                    }
                    else if vm.viewState == .ready && !vm.isShowingPopularMovies{
                        VStack {
                            HStack {
                                Text("Movies & TV")
                                    .bold()
                                    .font(.title3)
                                    .padding(.leading , 12)
                                Spacer()
                            }
                            SearchResultGrid(movies: vm.searchResults, movieDetailsToShow: $movieDetailsToShow)
                            
                        }
                    }
                }
                Spacer()
            }
            .foregroundColor(.white)
            if movieDetailsToShow != nil{
                MovieDetail(movie: movieDetailsToShow!, movieDetailsToShow: $movieDetailsToShow)
            }
            
        }
    }
}

#Preview {
    SearchView()
}
