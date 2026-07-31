//
//  NCreateNoteView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct NCreateNoteView: View {
    
    //Aquí se usa @StateObject porque estamos observando un conjunto de datos, nuestro ViewModel entonces no es suficiente el @State
    @StateObject var viewModel : NCreateNoteViewModel = NCreateNoteViewModel()
    
    
    var onNoteCreated : ((NCard) -> Void)?//Este clousure opcional permite comunicar a otras vistas(hacia atras) si se creo una nota para usarla. 
    
    func onTap(){
        //crear Nota
        let card =  viewModel.createNote()
        
        print("Esta es tu nueva card: \(card)")
        onNoteCreated?(card)
        
    }
    
    var body: some View {
        
        ScrollView{
            ZStack{
                
                VStack(alignment: .center, spacing: 25, ){
                    
                    Text(" Crear nueva nota ")
                        .bold()
                        .font(.largeTitle)
                        .padding(.bottom, 40)
                        .padding(.top, 10)
                    
                    NTextField(placeholder: "Titulo de la nota", text: $viewModel.nombreNota)
                    
                    
                    NTextEditor(texto: $viewModel.laNota)
 
                    HStack(spacing : 100){
                        Text("Tamaño")
                        
                        Picker("Tamaño ", selection: $viewModel.tamaño){
                            Text("Pequeño").tag(NCardType.small)
                            Text("Mediano").tag(NCardType.medium)
                        }
                        .pickerStyle(.palette)
                    }
                    .frame(width: 320, height: 55)
                    
                    
                    Toggle("Marcar como favorito", isOn: $viewModel.favorito)
                        .bold()
                        .lineLimit(1)
                        .frame(width: 320)
                        .tint(Color.green)
                    
                    
                    
                    Button(action: {
                        onTap()
                    }){
                        Text("Guardar nota")
                            .foregroundStyle(Color.black)
                            .frame(width: 320, height: 45)
                    }
                    .background(Color(
                    red: 204.0 / 255.0,
                    green: 222.0 / 255.0,
                    blue: 253.0 / 255.0))
                    .cornerRadius(10)
                    .padding()
                    .shadow(color:Color(
                        red: 204.0 / 255.0,
                        green: 222.0 / 255.0,
                        blue: 253.0 / 255.0),radius: 2)
                    
                }
            }
        }
    }
   
}

#Preview {
    NCreateNoteView()
}
