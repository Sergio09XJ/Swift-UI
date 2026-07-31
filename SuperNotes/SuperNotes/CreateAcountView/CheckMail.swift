//
//  CheckMail.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 02/08/25.
//

import SwiftUI
import SwiftUI_NotificationBanner

struct CheckMail: View {
    
    @State var anima : Bool = false
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    @State var checa : Bool = false
    @EnvironmentObject var modelo: ModeloAutenticación
    
    
    
    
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
            VStack{
                if(checa == false){
                    
                Text("Verifica tu C. electrónico")
                    .font(.system(size: 40))
                    .foregroundStyle(Color.gray.opacity(0.5))
                    .bold()
                    .lineLimit(2)
                    .multilineTextAlignment(.trailing)
                    .padding(.top, 50)
                    .padding(.leading, 100)
                    .padding(.leading, 20)
                    .padding(.bottom, 30)
                    .overlay{
                        if anima{
                        VStack {
                            BannerUIView(titulo: "¡Error!", mensaje: "No haz verificado tu correo.", colorUno: .red, colorDos: Color(
                                red: 244 / 255.0,
                                green: 181 / 255.0,
                                blue: 174 / 255.0))
                                .transition(.move(edge: .top).combined(with: .opacity))
                                
                            Spacer()
                        }
                      }
                    }
                
                
                Text("Revisa el correo con el que te registraste.")
                    .font(.system(size : 20))
                    .bold()
                    .lineLimit(3)
                    .multilineTextAlignment(.trailing)
                    .padding(.top, 0)
                    .padding(.leading, 150)
                    .padding(.trailing, 10)
                
                
                
                
                
                Button(action: {
                    modelo.correoVerificado(){ seVerifico in
                        if seVerifico{
                            checa = true
                        }else{
                            checa = true
                            //activarNotificación(true)
                        }
                        
                    }
                    
                }){
                    Text("Verificar Correo")
                        .foregroundStyle(Color.white)
                        .frame(width: 350, height: 45)
                }
                .background(Color.black)
                .cornerRadius(20)
                .padding()
                    
                HStack{
                    Text("¿No te llego el correo?")
                        .foregroundStyle(Color.gray)
                        .font(.system(size: 15))
                    
                    Button(action: {
                        modelo.verificarCorreo(){ verificado in
                            if  verificado {
                                print("Ya estas verificado")
                            }else{
                                print("Hubo un error al mandar la verificación")
                            }
                        }
                    }){
                        Text("Reenviar Correo")
                            .foregroundStyle(Color.black)
                            .font(.system(size: 15))
                    }
                }
                .multilineTextAlignment(.trailing)
                .padding(.leading, 70)
                    
                    
                }else{
                    NameView(Nombre: "", Apellido: "", mostrarSheet: $mostrarSheet, mostrarInicio : $mostrarInicio)
                        .transition(.asymmetric(insertion: .slide, removal: .scale))
                }

            }
            
        }

    }
}

#Preview {
    CheckMail( mostrarSheet: .constant(true), mostrarInicio:  .constant(true))
}
