//
//  MoreLikeThis.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 19/05/25.
//

import SwiftUI

struct MoreLikeThis: View {
    var movies : [Movie]
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
        
    ]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns){
                ForEach(movies) { movie in
                    StandardHomeMovie(movie : movie)
                        .frame(height : 200)
                }
            }
        }
    }
}

#Preview {
    MoreLikeThis(movies : exampleMovie)
}
