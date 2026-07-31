//
//  ModeloAutenticacion.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 05/08/25.
//

import Foundation
import FirebaseAuth
import FirebaseCore
import FirebaseFirestore


class ModeloAutenticación : ObservableObject{
    
    @Published var cuenta : NCuenta = NCuenta()
    @Published var cuentas : [NCuenta] = []
    @Published var baseUsuarios : CollectionReference
    init() {
        self.baseUsuarios = Firestore.firestore().collection("users")
    }
    
    func verificarEmail(_ email: String, completion: @escaping (Bool) -> Void) {
        Auth.auth().fetchSignInMethods(forEmail: email) { methods, error in
            print("El email es: \(email)")
            if let error = error{
                print("Error en verificarEmail \(error.localizedDescription)")
            } else {
                print("Métodos encontrados \(methods ?? [])")
            }
            
            guard let methods = methods else {
                return
            }
            
            let noExiste = methods.isEmpty
            completion(noExiste) // Llamamos al closure con el resultado
        }
    }
    
    
    
    func crearUsuarioEmail(_ email : String, _ contraseña : String, completion: @escaping (Bool) -> Void){
        Auth.auth().createUser(withEmail: email, password: contraseña){ result, error in
            if let error = error{
                print("Tenemos algún error: \(error.localizedDescription) ")
                    completion(true)
                    return
                }
            guard let result else{
                return
            }
            self.cuenta.id = result.user.uid
            print("Número de cuenta en agregar nombre" + self.cuenta.id)
            self.baseUsuarios.document(result.user.uid).setData([
                "email": email
            ]){ error in
                if let error = error {
                        print("Error guardando en Firestore al guardar el correo: \(error)")
                    } else {
                        print("Documento guardado email con éxito")
                    }
            }
                print("No tenemos error, no existe.")
                completion(false)
                return
                
            }
    }
    
    func checarContraseña(_ email : String,  _ contraseña : String, completion: @escaping (Bool) -> Void){
        Auth.auth().signIn(withEmail : email.trimmingCharacters(in: .whitespacesAndNewlines), password: contraseña.trimmingCharacters(in: .whitespacesAndNewlines)  ){ authResult, error in
            if let error = error{
                print("Error en Crear y verificar Contraseña \(error.localizedDescription)")
                completion(false)
                return
            }
            
            if let usuario = authResult?.user{
                completion(true) // Llamamos al closure con el resultado
            }else{
                completion(false)
            }
        }
    }
    
    func verificarCorreo(completion: @escaping (Bool) -> Void){
        Auth.auth().currentUser?.sendEmailVerification(){error in
            var booleano = true
            print("Se envio el correo.")
            if let error = error{
                print("Error en mandar correo de verficación de email \(error.localizedDescription)")
                booleano = false
            }
            completion(booleano)
        }
    }
    
    
    func correoVerificado(completion : @escaping (Bool) -> Void){
        
        Auth.auth().currentUser?.reload(){ error in
            
            if let error = error{
               print("Error en recargar el usuario \(error.localizedDescription)")
            }
            completion(Auth.auth().currentUser?.isEmailVerified ?? false)
            
        }
    }
    
    func verificarNum(_ numero : String, completion : @escaping (String?) -> Void) {
        PhoneAuthProvider.provider()
            .verifyPhoneNumber(numero, uiDelegate: nil){verificationID, error in
                if let error = error{
                    print("Error en verificar el número; metodo: verificarNum: \(error.localizedDescription)")
                }
              
                guard let verificadorUnico = verificationID else{
                    completion(nil)
                    print("No hay un verificationID")
                    return
                }
                /*
                self.baseUsuarios.document(self.cuenta.id).setData([
                "teléfono": numero
                ], merge:true){ error in
                    if let error = error {
                            print("Error guardando en Firestore al guardar el número: \(error)")
                        } else {
                            print("Documento guardado con éxito")
                        }
                }
                 */
                
                UserDefaults.standard.set(verificadorUnico, forKey: "authVerificationID")
                completion(verificadorUnico)
            }
    }
    
    func accesoNum(_ idVerification : String, _ codigoID : String ) -> PhoneAuthCredential{
        let credencial = PhoneAuthProvider.provider().credential(withVerificationID: idVerification, verificationCode: codigoID)
        return credencial
    }
    
    
    func agregarNombre(_ nombre : String, _ apellido : String){
        let nombreCompleto = nombre + " " + apellido
        
        guard let usuario = Auth.auth().currentUser else {
            print("No hay nadie logueado")
            return
        }
        let cambios = usuario.createProfileChangeRequest()
        cambios.displayName = nombreCompleto
        cambios.commitChanges(){ error in
            if let error = error {
                print("Hay un error en la actualización del nombre: \(error.localizedDescription)")
            }
        }
        print("Número de cuenta en agregar nombre" + self.cuenta.id)
        self.baseUsuarios.document(self.cuenta.id).setData([
        
        "nombre": nombre,
        "apellido": apellido
        ], merge:true){ error in
            if let error = error {
                    print("Error guardando en Firestore al guardar el nombre y el apellido: \(error)")
                } else {
                    print("Documento guardado con éxito")
                }
        }
    }
    
    func agregarNacimiento(_ nacimiento : Date){
        print("Número de cuenta en agregar edad" + self.cuenta.id)
        self.baseUsuarios.document(self.cuenta.id).setData([
            "nacimiento" : nacimiento,
            "edad" : Calendar.current.dateComponents([.year], from: nacimiento, to: Date())
        ], merge:true){ error in
            if let error = error {
                    print("Error guardando en Firestore al guardar el día de nacimiento y la edad: \(error)")
                } else {
                    print("Documento guardado con éxito")
                }
        }
    }
    

}
