//
//  ButtonPractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct ButtonPractice: View {
    //@State es un decorador que permite marcar a una variable como mutable, esta siempre esta escuchando para que en base a sus datos se redibuje la interfaz en base a lo que pusimos.
    @State var contador : Int = 0
    var body: some View {
            
            Button(action: {
                self.contador = self.contador + 1
                let generator = UIImpactFeedbackGenerator(style: .heavy)
                generator.impactOccurred()
            }){
                
                if contador % 2 == 0{
                    Image(systemName: "suit.heart")
                        .foregroundStyle(Color.red)
                        .shadow(color: Color.red, radius: 10)
                        .frame(width: 20, height: 20)
                }else{
                    Image(systemName: "suit.heart.fill")
                        .foregroundStyle(Color.red)
                        .frame(width: 20, height: 20)
                }
                
            }
            .buttonStyle(.plain)
    }
}

#Preview {
    ButtonPractice()
}
