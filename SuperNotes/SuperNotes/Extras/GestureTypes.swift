//
//  GestureTypes.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import SwiftUI

struct GestureTypes: View {
    
    @State var color : Color = .black //Creamos una variable de tipo Color
    @State var offset : CGSize  = .zero //Creamos una variable de tipo CGSize con .zero, 0 movimiento
    var body: some View {
        VStack{
            Circle()//Creamos el circulo
                .foregroundStyle(color)//Con color inicial negro
                .frame(width:100, height: 100)//Tamaño de 100 por 100
                .onTapGesture(count : 2) {//Le damos un gesto de tap
                    color = .red //despues de 2 toques cambia su color a red
                }
                .onLongPressGesture(minimumDuration: 2) { //Le damos un longpress, despues de 2 segundos de mantenerlo cambia su color a cyan con opacidad de 20%
                    color = .cyan.opacity(0.2)
                }
                .padding(.bottom, 50)//Damos separación de 50 hacía abajo
            
            
            Image("simbol")//Creamos la imagen simbol
                .resizable()//Le decimos que queremos cambiar su tamaño
                .offset(offset)//Lllamamos al modificador de vista  offset  con la variable offset que inicializa el movimiento en 0(sin movimiento); aplica desplazamiento en base a la variable offset
                .frame(width: 150, height: 150)//Le damos un tamaño de 150x150
                // Aplica un gesto de arrastre que actualiza la posición de la imagen con 'offset'
                .gesture(
                    DragGesture()
                        .onChanged {value in
                            offset = value.translation
                }
            )
         }
     }
    }


#Preview {
    GestureTypes()
}
