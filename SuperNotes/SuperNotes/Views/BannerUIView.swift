//
//  BannerUIView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 03/08/25.
//

import SwiftUI

struct BannerUIView: View {
    
    var titulo : String
    var mensaje : String
    var colorUno : Color
    var colorDos : Color

    var body: some View {
        
        HStack(alignment: .center){
            
            Text("\(titulo)  |  ")
                .foregroundStyle(colorUno)
                .font(.system(size : 23))
                .bold()
                
                
                
            Text(mensaje)
                .foregroundStyle(colorUno)
                .font(.system(size : 18))
                .bold()
        }
        .frame(width: 350 , height:50)
        .background(colorDos)
        .cornerRadius(10)
    }
}


#Preview {
    BannerUIView(titulo : "Error", mensaje : "Formato Incorrecto", colorUno : .red, colorDos: .red)
}
