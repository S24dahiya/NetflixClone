//
//  CustomTabSwitcher.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 15/05/25.
//

import SwiftUI

struct CustomTabSwitcher: View {
    @State private var currentTab : CustomTab = .episode
    var tabs : [CustomTab]
    var movie : Movie
    @Binding  var showSeasonPicker : Bool
    @Binding  var selectedSeason : Int
    func widthForTab(_ tab : CustomTab) -> CGFloat {
        let string = tab.rawValue
        return string.widthOfString(usingFont: .systemFont(ofSize: 16, weight: .bold))
    }
    var body: some View {
        VStack{
            ScrollView(.horizontal , showsIndicators: false){
                
                HStack(spacing : 20) {
                    ForEach(tabs, id : \.self){ tab in
                        VStack{
                            Rectangle()
                                .frame(width: widthForTab(tab) , height: 6)
                                .foregroundColor(tab == currentTab ? .red : .clear)
                        Button(action: {
                            currentTab = tab
                        }, label: {
                            Text(tab.rawValue)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(tab == currentTab ? .white : .gray)
                        })
                        .frame(width: widthForTab(tab) , height: 30)
                    }
                    }
                }
            }
            switch currentTab {
            case .episode:
                EpisodeView(episodes: movie.episode ?? [], showSeasonPicker: $showSeasonPicker, selectedSeason: $selectedSeason)
            case .trailers:
                TrailerList(trailers: movie.trailers)
            case .moretab:
                MoreLikeThis(movies:movie.moreLikeThisMovies)
            }
            
        }
        .foregroundColor(.white)
    }
}

enum CustomTab : String {
    case episode = "Episode"
    case trailers = "TRAILERS & MORE"
    case moretab = "MORE LIKE THIS"
    
}

#Preview {
    ZStack{
        Color.black
            .ignoresSafeArea(.all)
        CustomTabSwitcher(tabs : [.episode , .trailers , .moretab] , movie : exampleMovie1 , showSeasonPicker: .constant(false) , selectedSeason: .constant(1))
    }
}
