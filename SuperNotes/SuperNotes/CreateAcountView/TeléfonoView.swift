//
//  TeléfonoView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 02/08/25.
//

import SwiftUI

struct Tele_fonoView: View {
    
    @State var teléfono : String
    @State var checa : Bool = false
    @State var anima : Bool = false
    
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    
    @FocusState var enFoco : Bool
    
    @EnvironmentObject var modelo : ModeloAutenticación
    
    func esNumber(_ text : String) -> Bool {
        return text.count == 10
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
                    Text("¿Tu teléfono?")
                        .font(.system(size: 38))
                        .foregroundStyle(Color.gray.opacity(0.5))
                        .bold()
                        .lineLimit(1)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 50)
                        .padding(.leading, 140)
                        .padding(.trailing, 10)
                        .padding(.bottom, 30)
                        .overlay{
                            
                            if anima{
                            VStack {
                                BannerUIView(titulo: "¡Error!", mensaje: "Son menos de 10 Dígitos", colorUno: .red, colorDos: Color(
                                    red: 244 / 255.0,
                                    green: 181 / 255.0,
                                    blue: 174 / 255.0))
                                    .transition(.move(edge: .top).combined(with: .opacity))
                                    
                                Spacer()
                            }
                        }
                        }

                    
                    
                    Text("Este dato se pide como método de validación.")
                        .font(.system(size : 20))
                        .bold()
                        .multilineTextAlignment(.leading)
                        .padding(.top, 0)
                        .padding(.leading, 70)
                        .padding(.trailing, 6)
                    
                    
                    NTextField(placeholder: "Ingresa los 10 dígitos de tu teléfono.", text: $teléfono)
                        .keyboardType(.numberPad)
                        .focused($enFoco)
                        .overlay{RoundedRectangle(cornerRadius: 10)
                                .stroke((enFoco == true) ? .black : .gray, lineWidth : (enFoco == false) ? 1 :  3  )
                        }
                        .padding(.trailing, 15)
                        .padding(.leading, 55)
                        .onChange(of: teléfono) { newValue in
                            if esNumber(newValue){
                                checa = true
                            }
                        }
                      
                    
                    
                    Button(action: {
                        if esNumber(teléfono){
                            modelo.cuenta.numTeléfono = teléfono
                            print("Número de cuenta en agregar nombre" + modelo.cuenta.id)
                            modelo.baseUsuarios.document(modelo.cuenta.id).setData([
                            "teléfono": modelo.cuenta.numTeléfono
                            ], merge:true){ error in
                                if let error = error {
                                        print("Error guardando en Firestore al guardar el número: \(error)")
                                    } else {
                                        print("Documento guardado con éxito")
                                    }
                            }
                            checa = true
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
                }else {
                    CheckTele_fono(clave : "", mostrarSheet: $mostrarSheet, mostrarInicio: $mostrarInicio)
                        .transition(.asymmetric(insertion: .slide, removal: .scale))
                }
            }
            
        }

    }
}

#Preview {
    Tele_fonoView(teléfono : "", mostrarSheet: .constant(true), mostrarInicio: .constant(true))
}
