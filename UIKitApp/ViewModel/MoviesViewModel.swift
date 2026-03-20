//
//  MoviesViewModel.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation
import Combine

class MoviesViewModel: ObservableObject {
    
    @Published var movies: [Movie] = []
    @Published var errorMsg: String = ""
    @Published var uiState: UIState = .idle
//    var dataLoadedCompletion: (() -> Void)?
    
    private var apiClient: API = APIClient()
//    init(apiClient: API) {
//        self.apiClient = apiClient
//    }
    
    func fetchMovies(_ completion: @escaping ()->Void) {
        uiState = .loading
        print("xcxcxc fetchMovies")
        
        DispatchQueue.global(qos: .utility).async { [weak self] in
            guard let self = self else { return }
            apiClient.getMovies { result in
                
                self.uiState = .loading
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    switch result {
                    case .success(let data):
                        print("success \(data)")
                        movies = data
                    case .failure(let error):
                        print("failure \(error)")
                        errorMsg = error.localizedDescription
                    }
                    completion()
//                    self.dataLoadedCompletion!()
                }
            }
        }
    }
}

enum UIState {
    case idle, loading, loaded
}
