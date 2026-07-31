//
//  NInicio.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 31/07/25.
//

import SwiftUI
import SwiftUI_NotificationBanner

struct NInicio: View {
    
    @State var texto : String
    @State var mostrarSheet : Bool = false
    @State var anima : Bool = false
    @EnvironmentObject var modelo: ModeloAutenticación
    @State var noExisteCorreo : Bool = false
    @Binding var mostrarInicio : Bool
    
    @ViewBuilder
    func ButtonIniciarSesión(text : String) -> some View{
        Button(action : {
            
        }){
            Text(text)
                .frame(width: 320, height: 55)
                .overlay{RoundedRectangle(cornerRadius: 10 )
                        .stroke(.black, lineWidth: 1 )
                }
        }
        
    }
    
    func esEmail(_ text : String) -> Bool {
        let patron_correo = "[\\S]*@[\\w.-]{1,63}\\.\\w{2,63}"
        return text.range(of: patron_correo, options: .regularExpression) != nil
    }
        
    
    
    
    var body: some View {
        VStack(){
            
            Text("Notas X9")
                .font(.system(size: 60))
                .foregroundStyle(Color.gray.opacity(0.5))
                .bold()
                .lineLimit(6)
                .multilineTextAlignment(.leading)
                .padding(.top, 10)
                .padding(.leading, 100)
                .padding(.trailing, 5)
                .padding(.bottom, 230)
            
                .overlay{
                    if anima{
                    VStack {
                        BannerUIView(titulo: "¡Error!", mensaje: "Formato Incorrecto", colorUno: .red, colorDos: Color(
                            red: 244 / 255.0,
                            green: 181 / 255.0,
                            blue: 174 / 255.0))
                            .transition(.move(edge: .top).combined(with: .opacity))
                            
                        Spacer()
                    }
                }
                }
                
            
            NTextField(placeholder: "Ingresa tu correo o número", text: $texto)
                .keyboardType(.emailAddress)
                .onSubmit {
                    if esEmail(texto){
                        modelo.crearUsuarioEmail(texto, "001000"){ existencia in
                            noExisteCorreo = !existencia
                            if noExisteCorreo {
                                modelo.cuenta.correoElectronico = texto
                                modelo.verificarCorreo(){ _ in}
                            }
                        }
                        mostrarSheet = true
                    }else{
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
                }
                
               .sheet(isPresented: $mostrarSheet ){
                   if noExisteCorreo == true{
                     
                       Contrasen_aView(mostrarSheet:  $mostrarSheet, mostrarInicio:  $mostrarInicio)
                      
                   }else{
                       
                       AcessoContrasen_aView(mostrarSheet: $mostrarSheet, mostrarInicio: $mostrarInicio)
                   }
                }
               
                
            
            Text("O")
                .padding(.top, 30)
                .padding(.bottom, 30)
            
            ButtonIniciarSesión(text: "Inicia sesión con Apple")
                .padding(.bottom, 5)
            ButtonIniciarSesión(text: "Inicia sesión con Google")
                .padding(.bottom, 5)
            ButtonIniciarSesión(text: "Inicia sesión con Facebook")
                .padding(.bottom, 5)
            
            
        }
    }
}

#Preview {
    NInicio(texto:"", mostrarInicio : .constant(true))
}
