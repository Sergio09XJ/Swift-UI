 //
//  NCard.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import Foundation

struct NCard: Identifiable, Equatable{
    
    var id = UUID()
    var tittle: String
    var text: String
    var type: NCardType
    var favorite : Bool
    
   
 
}

enum NCardType{
    case small
    case medium
}


