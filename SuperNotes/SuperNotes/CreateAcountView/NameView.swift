//
//  NameView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 31/07/25.
//

import SwiftUI



struct NameView: View {
    
    @State var Nombre: String = ""
    @State var Apellido: String = ""
    @State var checa : Bool = false
    @State var espaciado : Bool = false
    @State var mensajeError : String = ""

    
    @State var anima : Bool = false
    
    @FocusState var isFocused: Field?
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    @EnvironmentObject var modelo : ModeloAutenticación

    
    enum Field: Hashable{
        case nombre
        case apellido
    }
    
    @ViewBuilder
    func NameTextFiel(placeholder : String, texto : Binding<String>, enFoco : FocusState<Field?>.Binding, valor : Field) -> some View{
 
        TextField(placeholder,text : texto)
            .padding()
            .focused(enFoco, equals: valor)
            .frame(width: 180, height: 55)
            .background( Color.white)
            .cornerRadius(10)
            .overlay{RoundedRectangle(cornerRadius: 15)
                    .stroke((enFoco.wrappedValue == valor) ? .black : .gray, lineWidth : (enFoco.wrappedValue == valor) ? 3 :  1  )
            }
    }
    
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
                if(checa == false){
                    Text("¿Cómo te llamas?")
                        .font(.system(size: 41))
                        .foregroundStyle(Color.gray.opacity(0.5))
                        .bold()
                        .lineLimit(1)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 50)
                        .padding(.leading, 45)
                        .padding(.trailing, 0)
                        .padding(.bottom, 30)
                        .overlay{
                            
                            if anima{
                            VStack {
                                BannerUIView(titulo: "¡Error!", mensaje: mensajeError, colorUno: .red, colorDos: Color(
                                    red: 244 / 255.0,
                                    green: 181 / 255.0,
                                    blue: 174 / 255.0))
                                    .transition(.move(edge: .top).combined(with: .opacity))
                                    
                                Spacer()
                            }
                        }
                        }

                    
                    
                    Text("Ingresa tu nombre verdadero.")
                        .font(.system(size : 20))
                        .bold()
                        .multilineTextAlignment(.leading)
                        .padding(.top, 0)
                        .padding(.leading, 80)
                        .padding(.trailing, 0)
                    
                    
                    
                    HStack(){
                        NameTextFiel(placeholder: "Nombre/s", texto: $Nombre, enFoco : $isFocused, valor: Field.nombre)
                            .onChange(of: isFocused) { nuevoFoco in
                                if(nuevoFoco == Field.nombre && Apellido.count == 0 ){
                                    if espaciado == true{
                                        mensajeError = "Falta el Apellido"
                                        activarNotificación(true)
                                        print("Entro al onChange del nombre")
                                    }else{
                                        espaciado = true
                                    }
                                }
                            }
                            
                        
                        NameTextFiel(placeholder: "Apellido/s", texto: $Apellido, enFoco : $isFocused, valor : Field.apellido)
                            .onChange(of: isFocused){nuevoFoco in
                                if(nuevoFoco == Field.apellido && Nombre.count == 0 ){
                                    if espaciado == true{
                                        mensajeError = "Falta el Nombre"
                                        activarNotificación(true)
                                    }else{
                                        espaciado = true
                                    }
                                }

                            }
                        
                    }
                    .padding(.top, 10)
                    
                    Button(action: {
                        if(Nombre != "" && Apellido != ""){
                            modelo.cuenta.nombre = Nombre
                            modelo.cuenta.nombre = Apellido
                            checa  = true
                        }else{
                            anima = true
                            activarNotificación(anima)
                        }
                    }){
                        Text("Siguiente")
                            .foregroundStyle(Color.white)
                            .frame(width: 350, height: 45)
                    }
                    .background(Color.black)
                    .cornerRadius(20)
                    .padding()
                }else {
                    AgeView(día: "1",
                            mes: "Enero",
                            año: "2000",
                            nacimiento: Date(), mostrarSheet: $mostrarSheet, mostrarInicio: $mostrarInicio)
                    .transition(.asymmetric(insertion: .slide, removal: .scale))
                }
                
            }
            
        }
    }
}

#Preview {
    NameView(mostrarSheet: .constant(true), mostrarInicio: .constant(true))
}
