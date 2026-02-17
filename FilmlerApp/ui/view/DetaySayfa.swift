//
//  DetaySayfa.swift
//  FilmlerApp
//
//  Created by Talha Pakdil on 15.02.2026.
//

import SwiftUI

struct DetaySayfa: View {
    var film = Filmler()
    var body: some View {
        VStack {
            
            Image(film.resim!).resizable().frame(width: 300,height: 400)
            
            Text("\(film.fiyat!)")
                .font(.system(size: 20, weight: .bold, design: .default))
            
            
        }.navigationTitle(film.ad!)
            .padding(10)
    }
}

#Preview {
    DetaySayfa()
}
