//
//  ProtocolComposition.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 10/03/26.
//

import Foundation

protocol Location {
    
}

protocol Weather {
    
}

typealias CityData = Weather & Location

class City: CityData {
    
}
