//
//  AppInfo.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import Foundation
import SwiftUI

class AppInfo : ObservableObject{
    @Published var cards : [NCard] = []
    @Published var cuenta : NCuenta = NCuenta()
    
    var favorites : [NCard]{
        cards.filter{$0.favorite}
    }
    
    func createNote(card : NCard){
        cards.append(card)
    }
    
    func setFav(card : NCard){
        if let index = cards.firstIndex(of : card){
            cards[index].favorite.toggle()
        }
    }
}


