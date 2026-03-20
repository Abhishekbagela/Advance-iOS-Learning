//
//  APIClient.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

protocol API {
    func getMovies(_ completion: @escaping (Result<[Movie], Error>) -> Void)
}

struct APIClient: API {
    
    func getMovies(_ completion: @escaping (Result<[Movie], Error>) -> Void) {
        let str = "https://my-json-server.typicode.com/horizon-code-academy/fake-movies-api/movies"
        
        let url = URLRequest(url: URL(string: str)!)
        
        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.dataNotFound))
                return
            }
            
            do {
                let decodedData = try Utility.decoder.decode([Movie].self, from: data)
                
                completion(.success(decodedData))
            } catch {
                completion(.failure(DataError.dataDecodingError))
            }
        }
        
        task.resume()
    }
    
}

enum APIError: String, Error {
    case dataNotFound = "Data Not Found"
}

enum DataError: String, Error {
    case dataDecodingError = "Data Decoding Error"
}

struct APIClientMock: API {
    func getMovies(_ completion: @escaping (Result<[Movie], any Error>) -> Void) {
        
    }
    
}
