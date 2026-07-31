//
//  NCardView.swift
//  SuperNotes
//
//  Created by Sergio Daniel Aguirre Consuegra on 29/07/25.
//

import SwiftUI

struct NCardView: View {
    
    let card : NCard
    
     var toggleFavorite : (() ->   Void)?
   
    func FavoriteButton() -> some View{
        
        Button(action: {
            toggleFavorite?()
            print("El favorito cambio a : \(card.favorite)")
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
           
        }){
            if !card.favorite{
               
                Image(systemName: "suit.heart")
                    .foregroundStyle(Color.red)
                    .shadow(color: Color.red, radius: 10)
                    .frame(width: 20, height: 20)
                
            }else{
              
                Image(systemName: "suit.heart.fill")
                    .foregroundStyle(Color.red)
                    .frame(width: 20, height: 20)
                

            }
        }
        .buttonStyle(.plain)
        
    
    }
    

    //Entre el ContentView y el body van las funciones
    @ViewBuilder //El decordador lo que hace es indicar que toda la función es una vista
    func CardSmallView() -> some View{
        
        ZStack{
            //Rectangulo ------------------------------------
            Rectangle()
                .frame(width:370, height:70)
                .foregroundStyle(Color(
                    red: 204.0 / 255.0,
                    green: 222.0 / 255.0,
                    blue: 253.0 / 255.0))
                .cornerRadius(15)
                .shadow(color:Color(
                    red: 204.0 / 255.0,
                    green: 222.0 / 255.0,
                    blue: 253.0 / 255.0),radius: 2)
            //Stack Horizontal -----------------------------
            HStack(spacing: 10){
                
                //Boton ------------------------------------
                Button(action: {print("Presionado")}){
                    Text(card.tittle)
                        .foregroundStyle(Color.white)
                        .bold()
                        .frame(width: 130, height: 40)
                }
                .background(Color.black)
                .cornerRadius(10)
                .padding(.leading, 0)
                
                //Texto ------------------------------------
                Text(card.text)
                    .font(.system(size:17))
                    .lineLimit(2)
                
                //Botton -----------------------------------
                FavoriteButton()
            }
        }.listRowSeparator(.hidden)
    }

    @ViewBuilder //Para indicar que es una vista
    func BigCardView() -> some View{
        ZStack{
            //Rectangulo ------------------------------------
            Rectangle()
                .frame(width:370, height:145)
                .foregroundStyle(Color(
                    red: 204.0 / 255.0,
                    green: 222.0 / 255.0,
                    blue: 253.0 / 255.0))
                .cornerRadius(15)
                .shadow(color:Color(
                    red: 204.0 / 255.0,
                    green: 222.0 / 255.0,
                    blue: 253.0 / 255.0),radius: 2)
            
            //Stack Horizontal --------------------------------
            VStack(spacing: 15){
                HStack(alignment: .top ){
                    
                    //Boton ------------------------------------
                    Button(action: {print("Presionado")}){
                        Text(card.tittle)
                            .foregroundStyle(Color.white)
                            .bold()
                            .frame(width: 155, height: 40)
                        
                    }
                    .background(Color.black)
                    .cornerRadius(10)
                    .padding(.leading, 60)
                    
                    //Botton -----------------------------------
                     FavoriteButton()
                    .padding(.leading, 30)
                }
                
                //Texto ------------------------------------
                Text(card.text)
                    .font(.system(size:17))
                    .lineLimit(2)
                
            }
        }.listRowSeparator(.hidden)
    }
    
    var body: some View {

        switch card.type{
            case .small:
                CardSmallView()
             case .medium:
                   BigCardView()
          }
        }

}

#Preview {
    NCardView(card: NCard(tittle: "Card 1", text: "Texto del card 1", type: .small, favorite: false))
        .padding()
    NCardView(card: NCard(tittle: "Card 1", text: "Texto del card 1", type: .medium, favorite: false))
}
