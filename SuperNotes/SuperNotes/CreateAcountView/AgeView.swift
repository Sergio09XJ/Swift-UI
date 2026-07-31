//
//  AgeView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 02/08/25.
//

import SwiftUI

struct AgeView: View {
    
    @State var día: String
    @State var mes: String
    @State var año: String
    //@State var checa : Bool = false
    @State var nacimiento : Date
    @State var anima : Bool = false
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    @EnvironmentObject var modelo : ModeloAutenticación
    
    func activarNotificación(_ activador : Bool){
        withAnimation {
            anima = true
            let generador = UINotificationFeedbackGenerator()
               generador.notificationOccurred(.warning)
            DispatchQueue.main.asyncAfter(deadline: .now() + 3){
                withAnimation{
                    anima = false
                }
            }
        }
    }
    
    var body: some View {
        ScrollView{
            VStack{
                Text("¿Cual es tu edad?")
                    .font(.system(size: 38))
                    .foregroundStyle(Color.gray.opacity(0.5))
                    .bold()
                    .lineLimit(1)
                    .multilineTextAlignment(.leading)
                    .padding(.top, 50)
                    .padding(.leading, 50)
                    .padding(.trailing, 5)
                    .padding(.bottom, 30)
                    .overlay{
                        
                        if anima{
                        VStack {
                            BannerUIView(titulo: "¡Error!", mensaje: "Necesitas ser mayor de 12 años", colorUno: .red, colorDos: Color(
                                red: 244 / 255.0,
                                green: 181 / 255.0,
                                blue: 174 / 255.0))
                                .transition(.move(edge: .top).combined(with: .opacity))
                                
                            Spacer()
                        }
                    }
                    }
                
                
                Text("Ingresa el año en que naciste.")
                    .font(.system(size : 20))
                    .bold()
                    .multilineTextAlignment(.leading)
                    .padding(.top, 0)
                    .padding(.leading, 80)
                    .padding(.trailing, 0)
                
                DatePicker("", selection: $nacimiento, displayedComponents: [.date])
                    .datePickerStyle(.wheel)
                
                
                Button(action: {
                    let añoUsuario = Calendar.current.component(.year, from: nacimiento)
                    let añoActual = Calendar.current.component(.year, from: .now)
                    if añoActual - añoUsuario >= 13{
                        modelo.cuenta.nacimiento = nacimiento
                       
                        mostrarSheet = false
                        mostrarInicio = false
                    }else{
                        activarNotificación(true)
                    }
                }){
                    Text("Siguiente")
                        .foregroundStyle(Color.white)
                        .frame(width: 350, height: 45)
                }
                .background(Color.black)
                .cornerRadius(20)
                .padding()
                
                
            }
            
        }
    }
    
}

#Preview {
    let formatter = DateFormatter()
     formatter.dateFormat = "yyyy/MM/dd"
     return AgeView(
         día: "1",
         mes: "Enero",
         año: "2000",
         nacimiento: formatter.date(from: "2025/08/02") ?? formatter.date(from: "2000/01/02")!, mostrarSheet: .constant(true), mostrarInicio : .constant(true))
}
