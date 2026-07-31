//
//  NTextEditor.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 30/07/25.
//

import SwiftUI

struct NTextEditor: View {
    
    @Binding var texto : String
    
    var body: some View {
        TextEditor(text: $texto)
            .padding()
            .frame(width: 320, height: 250)
            .background( Color.white)
            .cornerRadius(10)
            .overlay{RoundedRectangle(cornerRadius: 10)
                    .stroke(.black, lineWidth: 1)
            }
           
    }
    
}

#Preview {
    VStack{
        NTextEditor(texto : .constant("El texto del NTextEditro"))
        NTextEditor(texto : .constant("El texto del NTextEditro"))
    }
    .padding()
}
