//
//  NCreateNoteViewModel.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import Foundation

//El ObservableObject nos permite decirle a la vista, que observe toda la clase que tengan un published
class NCreateNoteViewModel : ObservableObject{
    
    @Published var nombreNota : String = ""
    @Published var laNota : String = ""
    @Published var tamaño : NCardType = .small
    @Published var favorito : Bool = false
    
    func createNote() -> NCard{
        //crear Nota
        let card =  NCard(tittle: nombreNota, text: laNota, type: tamaño, favorite: favorito)
        return card
        
    }
}

