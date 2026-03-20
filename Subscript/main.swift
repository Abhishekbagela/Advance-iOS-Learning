//
//  main.swift
//  Subscript
//
//  Created by Abhishek Bagela on 14/02/26.
//

import Foundation

//ARRAY

let array = [1,2,3,4]
//print(array[2])

//DICT

let map = ["name": "Abhishek", "age": 26, "address": "Vijay Nagar Indore"] as [String : Any]
//print("Name: \(map["name"]), Age: \(map["age"])")

//subscript

//What is subscript - it is a way of adding the extra functionality to struct, class or enum and can be performed that later using square brackets [], just like array and dictionary.

class Person {
    let name: String
    let age: Int
    let address: String
    
    init(name: String, age: Int, address: String) {
        self.name = name
        self.age = age
        self.address = address
    }
}

struct User {
    let name: String
    let age: Int
    let address: String
    
    init(name: String = "Guest",
         age: Int = 0,
         address: String = "Unknown") {
        self.name = name
        self.age = age
        self.address = address
    }
    
    subscript(value: UserValue) -> String {
        return switch value {
        case .name: name
        case .age: "\(age)"
        case .address: address
        case .all: "\(name), \(age), \(address)"
        }
    }
    
    enum UserValue {
        case name, age, address, all
    }
}


let user = User(name: "Abhishek", age: 29, address: "Indore")
//var person = Person()
print(user[.name])
print(user[.age])
print(user[.address])
print(user[.all])
