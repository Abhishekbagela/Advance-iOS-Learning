//
//  Utility.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

struct Utility {
    
    static var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }
    
    
}
