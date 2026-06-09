//
//  BuilderDesignPattern.swift
//  Design Patterns
//
//  Created by Abhishek Bagela on 29/05/26.
//

import Foundation

struct NetworkClient {
    var url: URL?
    var httpMethod: String
    var queryParam: [String:Any]?
    var body: Codable?
    var pathParam: [String]?
}

class NetworkClientBuilder {
    typealias Key = String
    typealias Value = Any
    typealias QueryParam = [Key: Value]
    typealias PathParam = String
    typealias T = Codable
    
    private var url: URL?
    private var httpMethod: String = HTTPMethod.GET.rawValue
    private var queryParam: QueryParam = [:]
    private var body: T?
    private var pathParam: [PathParam]?
    
    enum HTTPMethod: String {
        case GET, POST, PUT, DELETE
    }
    
    func setURL(_ str: String) throws -> NetworkClientBuilder {
        guard let url = URL(string: str) else {
            throw NSError(domain: "URL can not be empty or nil", code: 0)
        }
        self.url = url
        return self
    }
    
    func setHttpMethod(_ method: HTTPMethod) -> NetworkClientBuilder {
        httpMethod = method.rawValue
        return self
    }
    
    func setQueryParam(_ query: QueryParam) -> NetworkClientBuilder {
        queryParam = query
        return self
    }
    
    func setPathParam(_ pathParam: [PathParam]) -> NetworkClientBuilder {
        self.pathParam = pathParam
        return self
    }
    
    func setBody(_ body: T) -> NetworkClientBuilder {
        self.body = body
        return self
    }
    
    func build() -> NetworkClient {
        return NetworkClient(
            url: url,
            httpMethod: httpMethod,
            queryParam: queryParam,
            body: body,
            pathParam: pathParam
        )
    }
}
