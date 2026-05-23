//
//  ContentView.swift
//  AsyncImage
//
//  Created by Talha Pakdil on 23.05.2026.
//

import SwiftUI
internal import System

struct ContentView: View {
    var body: some View {
      
        NavigationView(){
            VStack{
                
                
                AsyncImage(url: URL(string: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF20DCX98yuEBVVS1LqJyKofEcxS_wU6M5GQ&s")!) { image in
                    image.resizable().frame(width: 200,height: 200,alignment: .center)
                } placeholder: {
                    ProgressView()
                }.padding(.top,30)
                
                List(superHeroArray) { superhero in
                                    Text(superhero.name)
                                        .font(.title3)
                                        .foregroundColor(.blue)
                                }
                
            }.navigationTitle(Text("Epam Book"))
           
        }
                            
        
    }
        
        
        
    }


#Preview {
    ContentView()
}
