//
//  FilmItems.swift
//  FilmlerApp
//
//  Created by Talha Pakdil on 15.02.2026.
//

import SwiftUI

struct FilmItems: View {
    
    var film = Filmler()
    var genislik = 0.0
    
    var body: some View {
        
        VStack(spacing: 15)
        {
            Image(film.resim!)
                .resizable()
                .frame(width: genislik)
            
            HStack{
                
                Text("\(film.fiyat!) ₺")
                    .font(.system(size: 24))
                    .foregroundColor(.black)
                Text("sepete ekle")
                    .padding(5)
                    .foregroundStyle(Color.white)
                    .background(Color.indigo)
                    .cornerRadius(10)
                    .padding(.bottom,8)
                    .onTapGesture {
                        print("sepete eklendi \(film.ad!)")
                    }
                    
                
            }
            
        }.background(Rectangle().fill(Color.white).shadow(radius: 5))
        
    }
}

#Preview {
    FilmItems()
}
