//
//  CheckTeléfono.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 02/08/25.
//

import SwiftUI
import FirebaseAuth

struct CheckTele_fono: View {
    
    @State var clave : String = ""
    @State var  uno : String = " "
    @State var  dos : String = " "
    @State var  tres : String = " "
    @State var  cuatro : String = " "
    @State var  cinco : String = " "
    @State var  seis : String = " "
    @State var checa : Bool = false
    @State var mensaje : String = "Faltan Valores"
    @State var anima : Bool = false
    @Binding var mostrarSheet : Bool
    @Binding var mostrarInicio : Bool
    @FocusState var valor : caracter?
    
    @EnvironmentObject var modelo : ModeloAutenticación
    
    enum caracter : Hashable{
        case uno
        case dos
        case tres
        case cuatro
        case cinco
        case seis
    }
    
    
    
    
    func valorDato(texto : Binding<String>, enFoco : FocusState<caracter?>.Binding, valor : caracter) -> some View{
    
        TextField(" ", text: texto)
            .font(.system(size : 38))
            .multilineTextAlignment(.leading)
            .keyboardType(.numberPad)
            .frame(width: 35 ,height: 50)
            .cornerRadius(20)
            .focused(enFoco, equals: valor)
            .overlay{RoundedRectangle(cornerRadius: 20)
                    .stroke((enFoco.wrappedValue == valor) ? .black : .gray, lineWidth : (enFoco.wrappedValue == valor) ? 3 :  1  )
            }
            .onChange(of: texto.wrappedValue){ nuevoValor in
                if nuevoValor.count == 2 || nuevoValor.count == 0{
                    switch valor {
                    case .uno:
                        if nuevoValor.count == 2{
                            enFoco.wrappedValue = .dos
                        }else {
                            uno = " "
                            return
                        }
                    case .dos:
                        if nuevoValor.count == 2{
                            enFoco.wrappedValue = .tres
                            
                        }else{
                            dos = " "
                            enFoco.wrappedValue = .uno
                        }
                    case .tres:
                        if nuevoValor.count == 2{
                            enFoco.wrappedValue = .cuatro
                        }else{
                            tres = " "
                            enFoco.wrappedValue = .dos
                        }
                    case .cuatro:
                        if nuevoValor.count == 2{
                            enFoco.wrappedValue = .cinco
                        }else{
                            cuatro = " "
                            enFoco.wrappedValue = .tres
                        }
                    case .cinco:
                        if nuevoValor.count == 2{
                            enFoco.wrappedValue = .seis
                        }else{
                            cinco = " "
                            enFoco.wrappedValue = .cuatro
                        }
                    default:
                        if nuevoValor.count == 2{
                            if uno != "" && dos != "" && tres != "" && cuatro != "" && cinco != "" && seis != ""{
                                enFoco.wrappedValue = nil
                            }else{
                                anima = true
                            }
                        }else{
                            seis = " "
                            enFoco.wrappedValue = .cinco
                        }
                       
                    }
                }
          }
    }
    
    func verificacion(){
        #if DEBUG
        if clave == "123456"{
            print("Entramos en la clave 123456")
            checa = true
        }else{
            mensaje = "Código Incorrecto"
            activarNotificación(true)
            return
        }
        #else
        modelo.verificarNum("+\(modelo.cuenta.numTeléfono)"){ idVerification in
            
            guard let idVerification = idVerification else{
                print("Pasamos a esta parte")
                mensaje = "No se pudo verificar tu número"
                anima = true
                return
            }
            
            
            let credencial = modelo.accesoNum(idVerification, clave)
            
                Auth.auth().signIn(with: credencial){
                    authResult, error in
                    if let error = error{
                        mensaje = "Código Incorrecto"
                        anima = true
                    }else{
                        checa = true
                    }
                    
                }
        }
        #endif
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
                    Text("Verifica tu teléfono")
                        .font(.system(size: 38))
                        .foregroundStyle(Color.gray.opacity(0.5))
                        .bold()
                        .lineLimit(2)
                        .multilineTextAlignment(.trailing)
                        .padding(.top, 50)
                        .padding(.leading, 150)
                        .padding(.bottom, 30)
                        .overlay{
                            if anima{
                            VStack {
                                BannerUIView(titulo: "¡Error!", mensaje: mensaje, colorUno: .red, colorDos: Color(
                                    red: 244 / 255.0,
                                    green: 181 / 255.0,
                                    blue: 174 / 255.0))
                                    .transition(.move(edge: .top).combined(with: .opacity))
                                    
                                Spacer()
                            }
                          }
                        }
                    
                    
                    Text("El código te llega por SMS.")
                        .font(.system(size : 20))
                        .bold()
                        .multilineTextAlignment(.leading)
                        .padding(.top, 0)
                        .padding(.leading, 100)
                    
                    
                    HStack{
                        valorDato(texto: $uno, enFoco: $valor, valor: caracter.uno)
                        valorDato(texto: $dos, enFoco: $valor, valor: caracter.dos)
                        valorDato(texto: $tres, enFoco: $valor, valor: caracter.tres)
                        valorDato(texto: $cuatro, enFoco: $valor, valor: caracter.cuatro)
                        valorDato(texto: $cinco, enFoco: $valor, valor: caracter.cinco)
                        valorDato(texto: $seis, enFoco: $valor, valor: caracter.seis)
                            .onChange(of: valor) { newValue in
                                if newValue == nil{
                                    clave = (uno + dos + tres + cuatro + cinco + seis)
                                    clave = clave.filter{$0 != " "}
                                }
                            }
                    }
                    .padding(.leading, 100)
                    
                    
                    
                    Button(action: {
                        if valor != nil {
                            mensaje = "Faltan Valores"
                            activarNotificación(true)
                        }else{
                            print("Imprimimos clave antes llamar a verificación para ver como es: \(clave)")
                            verificacion()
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
                    NameView(Nombre: "", Apellido: "", mostrarSheet: $mostrarSheet, mostrarInicio : $mostrarInicio)
                        .transition(.asymmetric(insertion: .slide, removal: .scale))
                }
                
                
            }
            
        }

    }
}

#Preview {
    CheckTele_fono( mostrarSheet: .constant(true), mostrarInicio: .constant(true))
}
