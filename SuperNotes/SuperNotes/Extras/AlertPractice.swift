//
//  AlertPractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct AlertPractice: View {
    
    @State var showSheet : Bool = false
    @State var showAlert : Bool = false
    
    let dummyCards = [
        NCard(tittle: "Ejemplo 1", text: "Texto 1", type: .small, favorite: false),
        NCard(tittle: "Ejemplo 2", text: "Texto 2", type: .medium, favorite: true)
    ]
    
    var body: some View {
        
        VStack{
            Button("Show Sheet") {
                //Activar alerta
                showSheet = true
            }
            
            Button("Show Alert") {
                //Activar alerta
                showAlert = true
            }
        }
        
        .alert("Este es un mensaje de alerta", isPresented: $showAlert){
            Button("Aceptar"){
                print("ACEPTAR")
            }
            
            Button("Cancelar"){
                print("CANCELAR")
            }
        }
            
            .sheet(isPresented: $showSheet) {
                NCreateNoteView()
            }
        }
    }


#Preview {
    AlertPractice()
}
