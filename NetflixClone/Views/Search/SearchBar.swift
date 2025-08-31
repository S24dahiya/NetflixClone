//
//  SearchBar.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 21/05/25.
//

//import SwiftUI
//
//struct SearchBar: View {
//    @State private var text : String = ""
//    @State private var isEditing : Bool = false
//    @State private var isLoading : Bool = false
//    var body: some View {
//        ZStack(alignment: .leading) {
//            Color.graySearchBackground
//                .frame(width: 300 , height :36)
//                .cornerRadius(8)
//            HStack {
//                Image(systemName: "magnifyingglass")
//                    .foregroundColor(Color.graySearchText)
//                    .padding(.leading , 10)
//                TextField("Search", text: $text)
//                    .background(Color.graySearchBackground)
//                    .cornerRadius(8)
//                    .padding(7)
//                    .padding(.leading , -7)
//                    .frame(width: 200, height: 36)
//                    .onTapGesture(perform: {
//                        isEditing = true
//                    })
//                if !text.isEmpty {
//                    if isLoading {
//                        Button(action: {
//                            text=""
//                        }, label: {
//                            ActivityIndicator(style: .medium, animate: .constant(true))
//                                .configure{
//                                    $0.color = .white
//                                }
//                        })
//                        .frame(width: 35 , height: 35)
//                    }
//                    else{
//                        Button(action: {
//                            text=""
//                        }, label: {
//                            Image(systemName: "xmark.circle.fill")
//                                .frame(width: 35 , height: 35)
//                                .foregroundColor(.graySearchText)
//                        })
//                    }
//                }
//                if isEditing{
//                    Button(action: {
//                        text = ""
//                        isEditing = false
//                    }, label: {
//                        Text("Cancel")
//                            .foregroundColor(.white)
//                    })
//                    .padding(.trailing , 10)
//                }
//            }
//            .foregroundColor(.white)
//        }
//    }
//}

import SwiftUI

struct SearchBar: View {
    
    @Binding var text: String
    
    @State private var isEditing = true
    
    @Binding var isLoading : Bool
    
    var body: some View {
        ZStack(alignment: .leading) {
            Color.graySearchBackground
                .frame(width: 305, height: 36)
                .cornerRadius(8)
            
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(Color.graySearchText)
                    .padding(.leading, 10)
                
                TextField("Search", text: $text)
                    .padding(7)
                    .padding(.leading, -7)
                    .padding(.horizontal, 10)
                    .background(Color.graySearchBackground)
                    .cornerRadius(8)
                    .foregroundColor(.white)
                    .onTapGesture(perform: {
                        isEditing = true
                    })
                    .animation(.default)
                
                if !text.isEmpty {
                    if isLoading {
                        Button(action: {
                            text = ""
                        }, label: {
                            ActivityIndicator(style: .medium, animate: .constant(true))
                                .configure {
                                    $0.color = .white
                                }
                        })
                        .padding(.trailing, 32)
                        .frame(width: 35, height: 35)
                        .background(Color.graySearchBackground)
                        
                    } else {
                        Button(action: {
                            text = ""
                        }, label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.graySearchText)
                                .frame(width: 35, height: 35)
                        })
                        .padding(.trailing, 18)
                    }
                }
                
                if isEditing {
                    Button(action: {
                        text = ""
                        isEditing = false
                        hideKeyboard()
                    }, label: {
                        Text("Cancel")
                            .foregroundColor(.white)
                    })
                    .padding(.trailing, 10)
                    .transition(.move(edge: .trailing))
                }
                
                
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black
            .edgesIgnoringSafeArea(.all)
        SearchBar(text: .constant("ass"), isLoading: .constant(true))
            .padding()
    }
}
