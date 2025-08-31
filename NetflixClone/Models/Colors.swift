//
//  Colors.swift
//  NetflixClone
//
//  Created by shivam.raj.kanwar on 21/05/25.
//

import Foundation
import SwiftUI

extension Color{
    static let greySearchBackground = Color("Gray_Search_background")
    static let greySearchText = Color("Gray_search_text")
}
extension View{
    func hideKeyboard(){
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        
    }
}
