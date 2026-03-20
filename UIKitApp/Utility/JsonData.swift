//
//  JsonData.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

struct JsonData {
    
    static func getMovies() -> [Movie]? {
        guard let data = Bundle.main.path(forResource: "Movies", ofType: ".json")?.data(using: .utf8) else {
            return nil
        }
        
        return try? Utility.decoder.decode([Movie].self, from: data)
    }
    
}

