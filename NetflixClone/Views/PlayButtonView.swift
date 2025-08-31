//
//  PlayButtonView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 13/05/25.
//

import SwiftUI

struct PlayButtonView: View {
    var text : String
    var imageName : String
    var backgroundColor = Color.white
    var action : () -> Void = { }
    var body: some View {
        Button(action: action,
               
               label: {
            HStack{
                Spacer()
                Image(systemName: imageName)
                    .font(.headline)
                Text(text)
                    .bold()
                    .font(.system(size: 16))
                Spacer()
            }
            .padding(.vertical, 6)
            .background(backgroundColor)
            .foregroundColor(backgroundColor == .white ? .black : .white)
            .cornerRadius(3.0)
        })
    }
}

#Preview {
    
    ZStack{
        Color.black
            .edgesIgnoringSafeArea(.all)
        PlayButtonView(text:"Play", imageName: "play.fill")
    }
    
}
