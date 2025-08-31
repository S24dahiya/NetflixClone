//
//  ContentView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 12/05/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showPreviewFullScreen = false
    @State private var PreviewStartingIndex: Int = 0
    @State private var previewCurrentPos : CGFloat = 1000
    @State private var  previewNewPos: CGFloat = 1000
    @State private var previewHorizontalDragActive: Bool = false
    let screen = UIScreen.main.bounds
    init(){
        UITabBar.appearance().isTranslucent = false
        UITabBar.appearance().barTintColor = UIColor.black
    }
    var body: some View {
        let previousDragGesture = DragGesture(minimumDistance: 20)
            .onChanged{value in
                if previewHorizontalDragActive{
                    return
                }
                if previewCurrentPos == .zero{
                    if abs(value.translation.width) > abs(value.translation.height){
                        previewHorizontalDragActive = true
                    }
                }
                let shouldBePosition = value.translation.height + self.previewNewPos
                if shouldBePosition < 0{
                    return
                }else{
                    self.previewNewPos = shouldBePosition
                }
            }
            .onEnded { value in
                if previewHorizontalDragActive{
                    previewHorizontalDragActive = false
                }
                let shouldBePosition = value.translation.height + self.previewNewPos
                if shouldBePosition < 0{
                    self.previewCurrentPos = .zero
                    self.previewNewPos = .zero
                }
                else{
                    let closingPoint = screen.size.height * 0.2
                    if shouldBePosition > closingPoint{
                        withAnimation{
                            self.showPreviewFullScreen = false
                            self.previewCurrentPos = screen.height + 20
                            self.previewCurrentPos = screen.height + 20
                        }
                    }else{
                        withAnimation{
                            self.previewNewPos = .zero
                            self.previewCurrentPos = .zero
                        }
                    }
                }
                previewHorizontalDragActive = false
            }
        return ZStack {
            TabView{
                HomeView(showPreviewFullScreen: $showPreviewFullScreen, PreviewStartingIndex: $PreviewStartingIndex)
                    .tabItem{
                        Image(systemName: "house")
                        Text("Home")
                    }.tag(0)
                SearchView()
                    .tabItem{
                        Image(systemName: "magnifyingglass")
                        Text("Search")
                    }.tag(1)
                CommingSoon()
                    .tabItem{
                        Image(systemName: "play.rectangle")
                        Text("Comming Soon")
                    }.tag(2)
                DownloadView()
                    .tabItem{
                        Image(systemName: "arrow.down.to.line.alt")
                        Text("Downloads")
                    }.tag(3)
                
                Text("More")
                    .tabItem{
                        Image(systemName: "equal")
                        Text("Home")
                    }.tag(4)
            }
            .accentColor(.blue)
            PreviewList(movies: exampleMovie, currentSelection: $PreviewStartingIndex, isVisible: $showPreviewFullScreen, externalDragGesture: previousDragGesture)
                .offset(y: previewCurrentPos)
                .isHidden(!showPreviewFullScreen)
                .animation(.easeIn)
                .transition(.move(edge: .bottom))
        }
        .onChange(of: showPreviewFullScreen) {value in
            if value{
                withAnimation {
                    previewCurrentPos = .zero
                    previewNewPos = .zero
                }
            }
            else{
                withAnimation(){
                    self.previewCurrentPos = screen.height + 20
                    self.previewNewPos = screen.height + 20
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
