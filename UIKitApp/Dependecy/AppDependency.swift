//
//  AppDependency.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

struct AppDependency {
    
    var apiClient: APIClient {
        APIClient()
    }
    
    var movieViewModel: MoviesViewModel {
        MoviesViewModel()
//        MoviesViewModel(apiClient: apiClient)
    }
    
    
}
