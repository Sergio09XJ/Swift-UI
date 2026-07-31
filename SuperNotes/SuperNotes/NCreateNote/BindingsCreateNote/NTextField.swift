//
//  NTextField.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import SwiftUI

struct NTextField: View {
    let placeholder : String
    @Binding var text : String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .frame(width: 320, height: 55)
            .background( Color.white)
            .cornerRadius(10)
            .overlay{RoundedRectangle(cornerRadius: 10)
                    .stroke(.black, lineWidth: 1)
            }
           
    }
    
}

#Preview {
    VStack{
        NTextField(placeholder: "Esribe el titulo",text: .constant(""))
        NTextField(placeholder: "Algo diferente ",text: .constant("El texto del del algo diferente"))
    }
    .padding()
    
    
}
