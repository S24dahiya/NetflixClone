//
//  HomeStack.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 20/05/25.
//

import SwiftUI

struct HomeStack: View {
    var vm : HomeViewModel
    var topRowSelection : HomeTopRow
    @Binding var movieDetailsToShow: Movie?    
    var selectedGenre : HomeGenre
    @Binding  var showPreviewFullScreen : Bool
    @Binding  var PreviewStartingIndex : Int
    
    var body: some View {
        ForEach(vm.allCategories, id: \.self){ category in
            VStack {
                HStack {
                    Text(category)
                        .font(.title3)
                        .bold()
                    Spacer()
                }
                ScrollView(.horizontal, showsIndicators: false){
                    HStack{
                        ForEach(vm.getMovie(forCat: category, andHomeRow: topRowSelection ,andGenre: selectedGenre )){ movie in
                            StandardHomeMovie(movie: movie)
                                .frame(width: 135 , height : 200)
                                .onTapGesture(perform: {
                                    movieDetailsToShow = movie
                                })
                            
                        }
                    }
                }
            }
            .padding(.leading , 6)
        }
    }
}
#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        
        ScrollView {
            HomeStack(vm: HomeViewModel(), topRowSelection: .home, movieDetailsToShow: .constant(nil) , selectedGenre: HomeGenre.AllGenre , showPreviewFullScreen: .constant(false) , PreviewStartingIndex: .constant(0))
        }
    }
    .foregroundColor(.white)
}

