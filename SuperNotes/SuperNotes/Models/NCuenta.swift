//
//  NCuenta.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 31/07/25.
//

import Foundation


struct NCuenta: Identifiable{
    
    var id : String
    var nombre: String
    var apellido: String
    var nickname : String
    var correoElectronico: String
    var numTeléfono : String
    var contraseña : String
    var nacimiento : Date
    
    init(){
        self.id = " "
        self.nombre  = " "
        self.apellido  = " "
        self.nickname  = " "
        self.correoElectronico = " "
        self.numTeléfono  = " "
        self.contraseña  = " "
        self.nacimiento  = Date()
    }

}


