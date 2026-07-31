//
//  TooglePractice.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct TooglePractice: View {
    @State var isAdult : Bool = false
    @State var age: Double = 18.0
    
    var body: some View {
        VStack{
            Text("Text: \(age.formatted(.number))")
            Slider(value: $age, in: 1...100,step: 1)
            
            Toggle("Es un adulto", isOn: $isAdult)
        }
        .padding()
        .onChange(of: isAdult){ newValue in
            if newValue == true  {
                age = 21
            }else{
                age = 10
            }
        }
        .onChange(of: age){newValue in
            if newValue >= 21  {
               isAdult = true
            }else{
                isAdult = false
            }         
        }
            
        
    }
}

#Preview {
    TooglePractice()
}
