//
//  DownloadView.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 24/05/25.
//

import SwiftUI

struct DownloadView: View {
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            VStack{
                HStack{
                    Image(systemName: "info.circle")
                    Text("smart download")
                    Text("ON")
                        .foregroundColor(.blue)
                    Spacer()
                }
                .padding()
                .font(.system(size: 18 , weight: .bold))
                ZStack{
                    Circle()
                        .foregroundColor(.graySearchBackground)
                        .padding(.horizontal , 100  )
                    Image(systemName: "arrow.down.to.line.alt")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width : 75)
                        .foregroundColor(.gray)
                    
                }
                .frame(height: 275)
                .padding(.top , 75)
                VStack(spacing : 20){
                    Text("Never be without Netflix")
                        .font(.title2)
                        .bold()
                    Text("Downloads shows and movies so you'll nevwe be without something to watch \n-- even when you're offline")
                        .multilineTextAlignment(.center)
                        .padding(.horizontal , 50)
                    Button(action: {}, label: {
                        Text("See what you can Download")
                            .foregroundColor(.black)
                            .padding()
                            .background(Color.white)
                    })
                }
                Spacer()
                
                
            }
            .foregroundColor(.white)
        }
    }
}

#Preview {
    ZStack {
        Color.black.edgesIgnoringSafeArea(.all)
        DownloadView()
    }
}
