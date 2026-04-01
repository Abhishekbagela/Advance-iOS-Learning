//
//  Movie.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

struct Movie: Codable {
    
    let id: String
    let movieId: Int
    let name: String
    let originalName: String
    let popularity: String
    let profilePath: String
    let character: String
    let created: String?
    let updated: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, popularity, character
        case movieId = "movie_id"
        case originalName = "original_name"
        case profilePath = "profile_path"
        case created = "created_at"
        case updated = "updated_at"
    }
}

/*
{
  "id": "723ae285-3653-4811-9b01-7fee283822a2",
  "movie_id": 1369,
  "name": "Christopher Grant",
  "original_name": "Christopher Grant",
  "popularity": "0.6",
  "profile_path": "https://image.tmdb.org/t/p/original",
  "character": "P.O.W. #2",
  "created_at": null,
  "updated_at": null
}*/
