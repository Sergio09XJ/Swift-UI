//
//  TextFieldPractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct TextFieldPractice: View {
    @State var name : String = ""
    @State var texto : String = ""
    @State var colorField : Color = .gray
    @State var colorEditor : Color = .gray
    var body: some View {
        //El simbolo de dolar permite enlazar el texto del TextField con el nombre
        ZStack{
            Color(
                red: 204.0 / 255.0,
                green: 222.0 / 255.0,
                blue: 253.0 / 255.0)
            .ignoresSafeArea()
            
            VStack{
                
                TextField("Name",text: $name)
                    .font(.headline)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(//.overlay superpone una vista sobre la que esta ocupando, con el mismo tamaño y alineación.
                        RoundedRectangle(cornerRadius: 10)//RoundedRectangle crea un rectangulo con una curvatura de 10 por cornerRadius
                            .stroke(colorField, lineWidth: 2)//Define la linea, su color y su anchura. 
                    )
                    .padding()
                    .onChange(of: name){newValue in
                        //Validación de cuando el name sea mayor a 10 caracteres
                        if newValue.isEmpty{
                            colorField = Color.gray
                        }else if  newValue.count < 10 {
                            colorField = Color.yellow
                        }else if newValue.count >= 10 {
                            colorField = Color.green
                        }
                    }
                
                
                TextEditor(text: $texto)
                    .font(.headline)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .scrollContentBackground(.hidden)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(colorEditor, lineWidth: 2)
                    )
                    .padding()
                    .onChange(of: texto){newValueEditor in
                        //Validación de cuando el name sea mayor a 10 caracteres
                         if newValueEditor.isEmpty{
                            colorEditor = Color.gray
                        }else if  newValueEditor.count <= 50 {
                            colorEditor = Color.green
                        }else if newValueEditor.count > 50 {
                            colorEditor = Color.red
                        }
                    }
            }
        }
    }
}

#Preview {
    TextFieldPractice()
}
