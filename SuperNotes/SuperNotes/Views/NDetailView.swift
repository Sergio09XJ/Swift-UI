//
//  NDetailView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import SwiftUI
//Esta es la vista a detalle de una nota
struct NDetailView: View {
    
    @State var card: NCard //Creamos la variable card de tipo NCard
    var body: some View {
        
        ScrollView {//Tenemos un scroll view
            VStack(spacing : 20){
                Text(card.tittle)//Ponemos el titulo del card
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.leading)
                
                Text(card.text) //El texto del card
                    .frame(maxWidth: .infinity)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                Spacer()
            }
        }
        //Personalización del card. 
        .background(Color.white)
        .cornerRadius(16)
        .padding()
        .background(Color.cyan.opacity(0.2))
    }
}

#Preview {
    NDetailView(card : NCard(tittle: "Hola", text: "Soy german", type: .small, favorite: false))
}
