//
//  SuperNotesApp.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 27/07/25.
//

import SwiftUI
import FirebaseCore
import FirebaseFirestore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}

@main //Aquí es donde se hace referencia a la primera vista.
struct SuperNotesApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    var body: some Scene {
        WindowGroup {
            ContentView() //El ContentView() Es donde comienza la vista.
            //Aquí llamamos al archivo ContentView con las especificaciones que ponemos ahí. 
        }
    }
}
