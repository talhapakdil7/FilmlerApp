//
//  Filmler.swift
//  FilmlerApp
//
//  Created by Talha Pakdil on 15.02.2026.
//

import Foundation

class Filmler:Identifiable{
    
    var ad:String?
    var id:Int?
    var resim:String?
    var fiyat:Int?
    
    init(){
        
        
    }
    
    
    init (id:Int,ad:String,resim:String,fiyat:Int){
        self.id = id
        self.ad = ad
        self.resim = resim
        self.fiyat = fiyat
    }
    
}
