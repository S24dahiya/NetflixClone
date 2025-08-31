//
//  PagerView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 25/05/25.
//

import SwiftUI

struct PagerView<Content : View>: View {
    let pageCount: Int
    @Binding var currentIndex: Int
    @Binding var translation: CGFloat
    @State private var verticalDragIsActive = false
    let externalDragGesture : _EndedGesture<_ChangedGesture<DragGesture>>
    let content : Content
    init(
        pageCount: Int,
        currentIndex: Binding<Int>,
        translation: Binding<CGFloat>,
        externalDragGesture : _EndedGesture<_ChangedGesture<DragGesture>>,
        @ViewBuilder content: () -> Content
    ){
        self.pageCount = pageCount
        self._currentIndex = currentIndex
        self._translation = translation
        self.externalDragGesture = externalDragGesture
        self.content = content()
    }
    var body: some View {
        GeometryReader {geo in
            HStack(spacing: 0){
                self.content.frame(width: geo.size.width)
            }
            .frame(width: geo.size.width , alignment: .leading)
            .offset(x: -CGFloat(self.currentIndex) * geo.size.width)
            .offset(x: self.translation)
            .animation(.interactiveSpring)
            .gesture(
                externalDragGesture.simultaneously(
                    with:
                        DragGesture(minimumDistance: 20).onChanged({value in
                            if verticalDragIsActive{
                                return
                            }
                            if value.translation.width < value.translation.height {
                                verticalDragIsActive = true
                                return
                                
                            }
                        translation = value.translation.width
                        })
                        .onEnded({value in
                            if verticalDragIsActive{
                                verticalDragIsActive = false
                                return
                            }
                        let offset = value.translation.width/geo.size.width
                        let newIndex = (CGFloat(self.currentIndex)-offset).rounded()
                        currentIndex = min( max(Int(newIndex) , 0) ,self.pageCount-1)
                        translation = .zero
                        })
                )
            )
        }
    }
}
//struct PagerDumy : View {
//
//    @State var currentIndex : Int = 0
//    @State var translation : CGFloat = .zero
//    var body : some View{
//        PagerView(pageCount: 3, currentIndex: $currentIndex, translation: $translation, externalDragGesture: <#_EndedGesture<_ChangedGesture<DragGesture>>#>){
//            Color.red
//            Color.blue
//            Color.green
//        }
//    }
//}
//
//#Preview {
//    PagerDumy()
//}
