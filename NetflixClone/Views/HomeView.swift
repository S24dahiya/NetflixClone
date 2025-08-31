//
//  HomeView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import SwiftUI

struct HomeView: View {
    var vm = HomeViewModel()
    let screen = UIScreen.main.bounds
    @State private var movieDetailsToShow : Movie? = nil
    @State private var topRowSelection : HomeTopRow = .home
    @State private var homeGenre : HomeGenre = .AllGenre
    @State private var showGenreSelection : Bool = false
    @State private var showTopRowSelection : Bool = false
    
    @Binding  var showPreviewFullScreen : Bool
    @Binding  var PreviewStartingIndex : Int
    
    var body: some View {
        ZStack{
            Color.black
                .edgesIgnoringSafeArea(.all)
            ScrollView(showsIndicators: false){
                // Main Home view
                LazyVStack {
                    TopRowButtons(topRowSelection: $topRowSelection, homeGenre: $homeGenre , showGenreSelection: $showGenreSelection , showTopRowSelection: $showTopRowSelection)
                    
                    
                    TopMoviePreview(movie: exampleMovie1)
                        .frame(width : screen.width)
                        .padding(.top, -110)
                        .zIndex(-1)
                    MoviePreviewRow(movies: exampleMovie , showPreviewFullScreen: $showPreviewFullScreen , PreviewStartingIndex: $PreviewStartingIndex)
                    HomeStack(vm: vm,
                              topRowSelection: topRowSelection,
                              movieDetailsToShow: $movieDetailsToShow,
                              selectedGenre: homeGenre ,
                              showPreviewFullScreen: $showPreviewFullScreen ,
                              PreviewStartingIndex: $PreviewStartingIndex
                    )
                }
            }
            if movieDetailsToShow != nil {
                MovieDetail(movie: movieDetailsToShow! , movieDetailsToShow: $movieDetailsToShow)
            }
            if showTopRowSelection{
                Group {
                    Color.black.opacity(0.9)
                    VStack(spacing : 40){
                        Spacer()
                        ForEach(HomeTopRow.allCases , id : \.self){ topRow in
                            Button(action: {
                                topRowSelection = topRow
                                showTopRowSelection = false
                            }, label: {
                                if topRow == topRowSelection{
                                    Text("\(topRow.rawValue)")
                                        .bold()
                                }
                                else{
                                    Text("\(topRow.rawValue)")
                                        .foregroundColor(.gray)
                                }
                                
                            })
                        }
                        Spacer()
                        Button(action: {
                            showTopRowSelection = false
                        }, label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 40))
                        })
                        .padding(.bottom , 30)
                    }
                }
                .edgesIgnoringSafeArea(.all)
                .font(.title2)
            }
            if showGenreSelection{
                Group {
                    Color.black.opacity(0.9)
                    
                    VStack(spacing : 40){
                        Spacer()
                        ScrollView {
                            ForEach(vm.allGenre , id : \.self){ genre in
                                Button(action: {
                                    homeGenre = genre
                                    showGenreSelection = false
                                }, label: {
                                    if genre == homeGenre{
                                        Text("\(genre.rawValue)")
                                            .bold()
                                    }
                                    else{
                                        Text("\(genre.rawValue)")
                                            .foregroundColor(.gray)
                                    }
                                    
                                })
                                .padding(.bottom , 40)
                            }
                        }
                        Spacer()
                        Button(action: {
                            showGenreSelection = false
                        }, label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 40))
                        })
                        .padding(.bottom , 30)
                        
                    }
                }
                .edgesIgnoringSafeArea(.all)
                .font(.title2)
            }
        }
        .foregroundColor(.white)
        
    }
}

#Preview {
    HomeView(showPreviewFullScreen: .constant(false), PreviewStartingIndex: .constant(0))
}

struct TopRowButtons: View {
    @Binding var topRowSelection : HomeTopRow
    @Binding var homeGenre : HomeGenre
    @Binding var showGenreSelection : Bool
    @Binding var showTopRowSelection : Bool
    
    var body: some View {
        switch topRowSelection {
        case .home:
            HStack{
                Spacer()
                Button(action: {
                    topRowSelection = .home
                },
                       label: {
                    Image("netflix_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50)
                })
                
                Spacer()
                Button(action: {
                    topRowSelection = .tvShows
                },
                       label: {
                    Text("TV Shows")
                })
                Spacer()
                Button(action: {
                    topRowSelection = .movies
                },
                       label: {
                    Text("Movies")
                })
                Spacer()
                Button(action: {
                    topRowSelection = .myList
                },
                       label: {
                    Text("My List")
                })
                
                
                Spacer()
            }
            .padding(.leading, 10)
            .padding(.trailing, 30)
        case .tvShows , .movies , .myList:
            HStack{
                Spacer()
                Button(action: {
                    topRowSelection = .home
                },
                       label: {
                    Image("netflix_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50)
                })
                
                HStack(spacing : 20) {
                    Button(action: {
                        showTopRowSelection = true
                    },
                           label: {
                        HStack {
                            Text(topRowSelection.rawValue)
                                .font(.system(size : 18))
                            Image(systemName: "triangle.fill")
                                .font(.system(size : 10))
                                .rotationEffect(.degrees(180), anchor: .center)
                        }
                    })
                    
                    Button(action: {
                        showGenreSelection = true
                    },
                           label: {
                        HStack {
                            Text(homeGenre.rawValue)
                                .font(.system(size: 12))
                            Image(systemName: "triangle.fill")
                                .font(.system(size : 6))
                                .rotationEffect(.degrees(180), anchor: .center)
                        }
                    })
                    Spacer()
                }
            }
            .padding(.leading, 10)
            .padding(.trailing, 30)
        }
        
    }
}

enum HomeTopRow : String , CaseIterable {
    case home = "Home"
    case tvShows = "TV Shows"
    case movies = "Movies"
    case myList = "My List"
}

enum HomeGenre : String , CaseIterable {
    case AllGenre="AllGenre"
    case Action="Action"
    case Comedy="Comedy"
    case Horror="Horror"
    case Thriller="Thriller"
}
