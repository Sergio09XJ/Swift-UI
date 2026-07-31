//
//  ContentView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 27/07/25.
//

import SwiftUI //El import de swift UI nos permite trabajar con todos los elementos de este


//Este es el ContentView que se llama desde el Main(SuperNotesApp)
struct ContentView: View { //View es una vista en swift ui, todo lo que se ve en pantalla
    
    @StateObject var appInfo = AppInfo()
    @State var mostrarInicio : Bool = true
    @StateObject var modelo = ModeloAutenticación()
    
    
    var body: some View {//body: es donde dibujamos toda la interface
        
        if mostrarInicio == true{
            NInicio(texto: "", mostrarInicio : $mostrarInicio)
                .environmentObject(modelo)
        }else{
            TabView{
                NListView()
                    .tabItem{
                        Label("Inicio", systemImage: "house.fill")
                            
                    }
                NListView(forFavorites : true)
                    .tabItem{
                        Label("favoritos", systemImage: "heart.fill")
                           
                    }
                
                ConverterView()
                    .tabItem{
                        Label("Convertidor", systemImage: "document.fill")
                           
                    }
                
                PersonView()
                    .tabItem{
                        Label("Cuenta", systemImage: "person.fill")
                            
                    }
            }
            
            .tint(Color(red: 204/255, green: 222/255, blue: 253/255))
           
            .environmentObject(appInfo)
            //Nos permite decirle a la vista que su enviromentObject es la appInfo, para que esto suceda el appInfo debe implementar el observable object
        }
    }
}

#Preview {
    ContentView() //Esto es el preview que se ve en XCode
}
