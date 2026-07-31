//
//  PickerPractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct PickerPractice: View {
    @State var fecha : Date = Date()
    @State var category : Int = 0
    @State var size: NCardType = .small
    var body: some View {
       /* DatePicker("fecha", selection: $fecha, displayedComponents: [.hourAndMinute] )
            .datePickerStyle(.wheel)
            .padding()*/
        /*
        Picker("Categorias", selection: $category ){
            Text("0").tag(0)
            Text("1").tag(1)
            Text("2").tag(2)
        }
        .pickerStyle(.menu)*/
        
        Picker("Tamaños", selection: $size){
            HStack{
                Text("Pequeño")
                Image(systemName: "widget.small")
            }.tag(NCardType.small)
            
            HStack{
                Text("Mediano")
                Image(systemName: "widget.medium")
            }.tag(NCardType.medium)
        }
        .pickerStyle(.automatic)
    }
}

#Preview {
    PickerPractice()
}
