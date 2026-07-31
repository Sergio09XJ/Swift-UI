//
//  NListView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct NListView: View {
    //Creamos un EnvromentObject para poder acceder al AppInto
    @EnvironmentObject var appInfo : AppInfo 
    
    //Creamos el showSheet para mostrarlo o no en base a esta propiedad
    @State var showSheet : Bool = false
    //Creamos showDetails para mostrar la vista de NDetailView
    @State var showDetails : Bool = false
    //Creamos la propiedad selectedCard para saber que nota presiono el ususario
    @State var selectedCard  : NCard?
    //Creamos propiedad colorNotas para hacer visible notas cuando hay una lista
    var forFavorites  : Bool = false
     
    
    var body: some View {
        
        
        
        //Navigation Stack para movernos a diferentes Views.
        NavigationStack{
            
            
            
            //Si no hay cartas entonces no mostramos nada.
            if appInfo.cards.isEmpty{
                Text("Aun no cuentas con Notas en tu app, agrega una nota nueva")
                    .font(.system(size: 42))
                    .foregroundStyle(Color.gray.opacity(0.5))
                    .bold()
                    .lineLimit(6)
                    .multilineTextAlignment(.leading)
                    .padding(.top, 30)
                    .padding(.leading, 10)
                    .padding(.trailing, 75)
                    .padding(.bottom, 1)
                Spacer()
            }
            
            List{//Mostramos las cartas en revesa, así la mas nueva es la mas alta.
                ForEach(forFavorites ? appInfo.favorites.reversed() : appInfo.cards.reversed()){ card in
                    //Mostramos el card en la lista
                    NCardView(card: card){
                        appInfo.setFav(card: card)

                    }
                        .onTapGesture{//Si fue presionado entonces
                            selectedCard = card //lo guardamos el la propiedad selectedCard
                            showDetails = true //Ponemos ShowDetails para activar el NavigationStack
                        }
                }
            }
            .listStyle(.plain)
            .listRowSeparator(.hidden)
            //Preferencias para mostrar las cartas
            .sheet(isPresented: $showSheet) {//sheet para mostrarlo en caso de que showSheet sea true
                NCreateNoteView(){ card in //Llamamos a NCreateNoteView y guardamos la carta en card, aquí hacemos uso del clousure onCreateCard?
                    print(card)
                    appInfo.createNote(card : card)//Agregamos la carta al app info
                    showSheet = false//Hacemos el showSheet falso para salir.
                }
            }
            
            //Destino del navigation en este caso comienza la propiedad en falso
            .navigationDestination(isPresented: $showDetails) {
                if let selectedCard {//En caso de que haya un card en selected card
                    //lo usamos para entrar a la vista NDetailView.
                    NDetailView(card : selectedCard)
                }
            }
            .navigationTitle("Notas")
            .toolbarBackground(Color.cyan.opacity(0.1), for: .navigationBar)
            .toolbar{
                Button{
                    showSheet = true //Hacemos el showSheet true para mostarlo
                } label : {
                    Image(systemName : "plus")
                }
            }
        }
    }
       
}

#Preview {
    //El preview también necesita una instancia del enviromentObject
    NListView()
        .environmentObject(AppInfo())
        
        
}
