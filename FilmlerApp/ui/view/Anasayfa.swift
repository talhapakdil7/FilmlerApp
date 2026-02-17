//
//  ContentView.swift
//  FilmlerApp
//
//  Created by Talha Pakdil on 15.02.2026.
//

import SwiftUI

struct Anasayfa: View {
    
    @State private var filmler = [Filmler]()
    
    var body: some View {
       
    GeometryReader { geometry in
        
        let ekranGenislik = geometry.size.width
        let itemGenislik = (ekranGenislik - 40)/2
        
        
        
            NavigationStack {
        
                ScrollView{
                    
                    LazyVGrid(columns: [GridItem(.flexible()),GridItem(.flexible())],spacing: 20){
                        
                        ForEach(filmler){ film in
                            
                            NavigationLink( destination: DetaySayfa(film: film)){
                                
                                FilmItems(film:film,genislik: itemGenislik)
                                
                            }
                                            
                                            
                        }
                    }
                    
                    
                }
                .padding(10)
                .navigationTitle(Text("Filmler"))
                    .onAppear{
                        
                        var liste = [Filmler]()
                       var film1 = Filmler(id: 1, ad: "django", resim: "django", fiyat: 12)
                        
                        var film2 = Filmler(id: 2, ad: "inception", resim: "inception", fiyat: 11)
                        var film3 = Filmler(id: 3, ad: "interstellar", resim: "interstellar", fiyat: 14)
                        liste.append(film1)
                        liste.append(film2)
                        
                        self.filmler = liste
                    }
                
                
              }
        }


    }
}

#Preview {
    Anasayfa()
}
