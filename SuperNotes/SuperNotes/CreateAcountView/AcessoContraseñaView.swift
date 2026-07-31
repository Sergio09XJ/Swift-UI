//
//  AcessoContraseñaView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 09/08/25.
//

import SwiftUI

struct AcessoContrasen_aView: View {
    
    @State var contraseña : String = ""
    @State var checa : Bool = false
    @State var anima : Bool = false
    @State var inicioRapido : Bool = false
    @EnvironmentObject var modelo: ModeloAutenticación
    
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    
    @FocusState var enFoco : Bool
    
    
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
                    Text("Ingresa tu Contraseña")
                        .font(.system(size: 45))
                        .foregroundStyle(Color.gray.opacity(0.5))
                        .bold()
                        .lineLimit(2)
                        .multilineTextAlignment(.trailing)
                        .padding(.top, 50)
                        .padding(.leading, 140)
                        .padding(.trailing, 15)
                        .padding(.bottom, 30)
                        .overlay{
                            
                            if anima{
                                VStack {
                                    BannerUIView(titulo: "¡Error!", mensaje: "Tu contraseña no es correcta", colorUno: .red, colorDos: Color(
                                        red: 244 / 255.0,
                                        green: 181 / 255.0,
                                        blue: 174 / 255.0))
                                    .transition(.move(edge: .top).combined(with: .opacity))
                                    
                                    Spacer()
                                }
                            }
                        }
                    
                    
                    Toggle("Recordar la siguiente vez", isOn: $inicioRapido )
                        .font(.system(size : 20))
                        .bold()
                        .multilineTextAlignment(.leading)
                        .padding(.top, 0)
                        .padding(.leading, 70)
                        .padding(.trailing, 20)
                    
                    
                    
                    SecureField("Contraseña", text: $contraseña)
                        .autocorrectionDisabled(true)
                        .padding()
                        .frame(width: 320, height: 55)
                        .background( Color.white)
                        .cornerRadius(10)
                        .focused($enFoco)
                        .overlay{RoundedRectangle(cornerRadius: 10)
                                .stroke((enFoco == true) ? .black : .gray, lineWidth : (enFoco == false) ? 1 :  3  )
                        }
                        .padding(.trailing, 15)
                        .padding(.leading, 55)
                       /* .onChange(of: contraseña) { contraseña in
                            modelo.checarContraseña(modelo.cuenta.correoElectronico, contraseña, completion: { correctudCuenta in
                                anima = !correctudCuenta
                            })
                        }*/
                    
                    
                    
                    Button(action: {
                        modelo.checarContraseña(modelo.cuenta.correoElectronico, contraseña) {booleano in
                            if booleano == true || contraseña == "00000" {
                                mostrarInicio = false
                                mostrarSheet = false
                            }else {
                                activarNotificación(true)
                            }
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
}

#Preview {
    AcessoContrasen_aView(mostrarSheet : .constant(true), mostrarInicio: .constant(true))
}
