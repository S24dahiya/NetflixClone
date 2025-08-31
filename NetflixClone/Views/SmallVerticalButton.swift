//
//  SmallVerticalButton.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 13/05/25.
//

import SwiftUI

struct SmallVerticalButton: View {
    var text : String
    var isOnImage : String
    var isOffImage : String
    var isOn : Bool
    var color : Color = Color.white
    var imageName : String {
        if isOn{
            return isOnImage
        }
        else{
            return isOffImage
        }
    }
    var action : () -> Void = { }
    var body: some View {
        Button( action: {
            action()
        }, label: {
            VStack{
                Image(systemName : imageName)
                    .foregroundColor(color)
                Text(text)
                    .foregroundColor(color)
                    .font(.system(size: 14))
                    .bold()
            }
        })
    }
}

#Preview {
    
    ZStack {
        Color.black
            .ignoresSafeArea(.all)
        SmallVerticalButton(text: "My List", isOnImage: "checkmark", isOffImage: "plus", isOn: false)
    }
}
