//
//  ContraseñaView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 02/08/25.
//

import SwiftUI

struct Contrasen_aView: View {
    
    @State var Contraseña : String = ""
    @State var ContraseñaTwo : String = ""
    @State var anima : Bool = false
    @State var checa : Bool = false
    @State var espaciado : Bool = false
    @State var mínimoContraseña : String = #"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_-]).{8,}$"#
    @State var tipoError : String = ""
    @Binding var mostrarSheet : Bool

    @Binding var mostrarInicio : Bool
    
    @EnvironmentObject var modelo: ModeloAutenticación
    
    enum elección : Hashable {
        case inicial
        case secundario
    }
    
    @FocusState var vista : elección?
    
    func NameTextFiel(placeholder : String, texto : Binding<String>, enFoco : FocusState<elección?>.Binding, valor : elección) -> some View{
        
        SecureField(placeholder,text : texto)
            .padding()
            .focused(enFoco, equals: valor)
            .frame(width: 280, height: 55)
            .background( Color.white)
            .cornerRadius(10)
            .overlay{RoundedRectangle(cornerRadius: 15)
                    .stroke((enFoco.wrappedValue == valor) ? .black : .gray, lineWidth : (enFoco.wrappedValue == valor) ? 3 :  1  )
            }
            
 
    }
    
    func checaSeguridad(_ contraseña : String) -> Bool{
        return  contraseña.range(of: mínimoContraseña, options: .regularExpression) != nil
            
        
    }
    
    func activarNotificación(_ activador : Bool){
        withAnimation {
            anima = true
            let generador = UINotificationFeedbackGenerator()
               generador.notificationOccurred(.warning)
            DispatchQueue.main.asyncAfter(deadline: .now() + 2){
                withAnimation{
                    anima = false
                }
            }
        }
    }

    
    
    
    var body: some View {
        ScrollView{
            if checa == false{
                VStack{
                    Text("Ingresa una Contraseña")
                        .font(.system(size: 31))
                        .foregroundStyle(Color.gray.opacity(0.5))
                        .bold()
                        .lineLimit(1)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 40)
                        .padding(.leading, 50)
                        .padding(.trailing, 10)
                        .padding(.bottom, 30)
                        .overlay{
                            if anima{
                                VStack {
                                    BannerUIView(titulo: "¡Error!", mensaje: tipoError, colorUno: .red, colorDos: Color(
                                        red: 244 / 255.0,
                                        green: 181 / 255.0,
                                        blue: 174 / 255.0))
                                    .transition(.move(edge: .top).combined(with: .opacity))
                                    
                                    Spacer()
                                }
                            }
                        }
                    
                    
                    Text("Debe tener 8 letras y/o números así como un caracter especial")
                        .font(.system(size : 20))
                        .bold()
                        .multilineTextAlignment(.trailing)
                        .padding(.top, 0)
                        .padding(.leading, 35)
                        .padding(.trailing, 6)
                    
                    VStack{
                        
                        NameTextFiel(placeholder: "Ingresa tu contraseña", texto: $Contraseña, enFoco: $vista, valor: elección.inicial)
                            .textContentType(.newPassword)
                            .onChange(of: vista) { nuevoFoco in
                                if(nuevoFoco == elección.inicial && ContraseñaTwo.count == 0 ){
                                    if espaciado == true{
                                        tipoError = "Campo vacío"
                                        activarNotificación(true)
                                    }else{
                                        espaciado = true
                                    }
                                }
                            }
                        
                        NameTextFiel(placeholder: "Verifica tu contraseña", texto: $ContraseñaTwo, enFoco: $vista, valor: elección.secundario)
                            .textContentType(.newPassword)
                            .onChange(of: vista) { nuevoFoco in
                                if(nuevoFoco == elección.secundario && Contraseña.count == 0 ){
                                    if espaciado == true{
                                        tipoError = "Campo vacío"
                                        activarNotificación(true)
                                    }else{
                                        espaciado = true
                                    }
                                }
                            }
                        
                    }
                    .padding(.trailing, 6)
                    .padding(.leading, 88)
                    
                    Button(action: {
                        if(Contraseña.count == 0) || (ContraseñaTwo.count == 0){
                            tipoError = "Campo vacío"
                            activarNotificación(true)
                        }else if(Contraseña != ContraseñaTwo){
                            tipoError = "Los valores no coinciden"
                            activarNotificación(true)
                        }else if(!checaSeguridad(Contraseña)){
                            tipoError = "No cumple con los requisitos."
                            activarNotificación(true)
                        }else{
                            modelo.cuenta.contraseña = Contraseña
                           //Aquí va la actualización de la contraseña
                            checa = true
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
            }else{
                CheckMail( mostrarSheet: $mostrarSheet, mostrarInicio : $mostrarInicio)
                    .transition(.asymmetric(insertion: .slide, removal: .scale))
            }
        }
    }
}

#Preview {
    Contrasen_aView( mostrarSheet:  .constant(false), mostrarInicio: .constant(true))
}
