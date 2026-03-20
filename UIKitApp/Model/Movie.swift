//
//  Movie.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

struct Movie: Codable {
    let poster: String?
    let runtime: String
    let title: String
    let year: String
    
    enum CodingKeys: String, CodingKey {
        case poster = "Poster"
        case runtime = "Runtime"
        case title = "Title"
        case year = "Year"
    }
}
