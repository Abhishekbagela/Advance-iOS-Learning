//
//  ProtocolComposition.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 10/03/26.
//

import Foundation

// Classic example of Protocol composition is:

// MARK: Codable is a typealias of Encodable & Decodable composition

//typealias Codable = Encodable & Decodable

// composition is a combination of multiple protocol

protocol UserName { }
protocol UserAge { }

struct User: UserName, UserAge {
    
}

protocol Location {
    
}

protocol Weather {
    
}

typealias CityData = Weather & Location

class City: CityData {
    
}



