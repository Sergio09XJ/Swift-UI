//
//  AnimationsPractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import SwiftUI

struct AnimationsPractice: View {
    
    @State var showBlack : Bool = false
    @State private var progress: Double = 0.0
    
    var body: some View {
        VStack{//Creamos un VStack
            
            Circle()//Creamos un circulo
                .backgroundStyle(Color.cyan.opacity(0.2)) //De colocr cyan con 20% de opacidad
                .frame(width: 200, height: 200) //De tamaño 200x2oo
                .onTapGesture {//Usamos un toque como gesto
                    withAnimation {
                        showBlack.toggle() //Con una animación en base a la propiedad showblack
                    }
                }
            if showBlack{//Si es true
                Circle()//Creamos un criculo negro con opacidad 20%
                    .backgroundStyle(Color.black.opacity(0.2))
                    .frame(width: 200, height: 200)//De tamaño 200x200
                    .transition(.asymmetric(insertion: .slide, removal: .scale))
            }
            Spacer()//Espaciador
            
            Text("Cargando ... ")//Texto cargando
                .font(.headline)
            
            ProgressView(value : progress)//Creamos el progress var que inicia en 0.0
                .progressViewStyle(LinearProgressViewStyle())//Es de tipo Linear
                .frame(width: 250, height: 28)//Tamaño 250 por 25
                .padding()//Espaciado
            
            Button("Aumentar Progreso"){//Creamos un boton
                withAnimation {//Con animación
                    
                    progress = min(progress + 0.1, 1.0)//Aumentamos en 0.1 el progress bar y si llega a ser mayor a 1 lo dejamos en 1.0 el minimo para que no siga, el progress bar no va mas allá de eso
                    if progress == 1.0{//En este caso si llega a 1.0 lo regresamoa 0.0
                        progress = 0.0
                    }
                }


            }
        }
    }
}

#Preview {
    AnimationsPractice()
}
