//
//  CommingSoon.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import SwiftUI

struct CommingSoon: View {
    @State private var showNotificationList : Bool = false
    @State private var navBarHidden : Bool = true
    @State private var MovieDetailToShow : Movie? = nil
    @State private var scrollOffset : CGFloat = 0.0
    @State private var activeIndex  = 0
    @ObservedObject var vm  = CommingSoonVM()
    func updateActiveIndex(fromScroll scroll : CGFloat){
        if scroll < 105 {
            activeIndex = 0
        }
        else{
            let remove105 = scroll  - 105
            let active = Int(remove105 / 410) + 1
            activeIndex = Int(active)
        }
    }
    var body: some View {
        let movies = vm.movies.enumerated( ).map({$0})
        let ScrollTrackingBinding = Binding{
            return scrollOffset
        }set: { newVal in
            scrollOffset = newVal
            updateActiveIndex(fromScroll: newVal)
        }
        return Group {
                ZStack {
                    Color.black
                        .edgesIgnoringSafeArea(.all)
                    TrackableScrollView(.vertical , showIndicators: false , contentOffset: ScrollTrackingBinding){
                        LazyVStack{
                            NotificationBar(showNotificationList: $showNotificationList)
                            ForEach(Array(movies), id : \.offset){ index, movie in
                                CommingSoonRow(movie: movie, MovieDetailToShow: $MovieDetailToShow)
                                    .frame(height : 400)
                                    .overlay(
                                        Group{
                                            index == activeIndex ? Color.clear : Color.black.opacity(0.8)
                                        }
                                            .animation(.easeInOut)
                                    )
                            }
                        }
                    }
                    
                }
//                NavigationLink(destination: Text("Notification List"), isActive: $showNotificationList , label : {
//                    
//                    
//                    EmptyView()
//                })
//                .navigationTitle("")
//                navigationBarHidden(navBarHidden)
//                    .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification), perform: {_ in self.navBarHidden = true
//                        
//                    })
//                    .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification) , perform: {_ in
//                        self.navBarHidden = false
//                    })
            }
        
    }
}

#Preview {
        CommingSoon()
}
