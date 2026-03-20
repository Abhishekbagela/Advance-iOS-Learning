//
//  main.swift
//  Class + Struct
//
//  Created by Abhishek Bagela on 05/01/26.
//

import Foundation

//Types of initializers

// Convenient Init
// Default or Designated or Standard init

class Person {
//    private var name: String
//    private var lastName: String
//    private var age: Int
    
    // Default init - Swift will provide it when the default values are declared
     private var name: String = "name"
     private var lastName: String = "lastName"
     private var age: Int = 0
    
    // Designated or Standard init
//    init(name: String, lastName: String, age: Int) {
//        self.name = name
//        self.lastName = lastName
//        self.age = age
//    }
    
    /*
    init(name: String, lastName: String = "", age: Int = 0) {
        self.name = name
        self.lastName = lastName
        self.age = age
    }*/
    /*
    convenience init(name: String) {
        self.init(name: name, lastName: "", age: 0)
    }
    
    convenience init(fullName: String) {
        let first = String(fullName.split(separator: " ").first ?? "")
        let last = String(fullName.split(separator: " ").last ?? "")
        self.init(name: first, lastName: last, age: 0)
    }
    */
    //Methods
    
    func firstName() -> String {
        return name
    }
    
    func fullName() -> String {
        return name + " " + lastName
    }
    
    func nameAndAge() -> String {
        return name + String(age)
    }
}
//
//let defaultInit = Person()
//
//print(defaultInit.fullName())


//let p1 = Person(name: "Abhishek")
//let p2 = Person(fullName: "Abhishek Bagela")
//
//print(p1.firstName(), p2.fullName(), separator: ", ")

struct Animal {
    var name: String
    var breed: String
    
//    var name: String = "Dog"
//    var breed: String = "Labroud"
    //Default init - if properties are having default values
    
    //Designated init
    init(name: String, breed: String) {
        self.name = name
        self.breed = breed
    }
    
    //convenience init - not need of it as it only available in classes due to inheritance support that
    //struct do not have directly
    
    init(defaultBreed name: String) {
        self.init(name: name, breed: "Labroud")
    }
    
}


//let animal = Animal(name: "", breed: "") // Memberwise init

//let animal2 = Animal() //Default


//Inheritance -

class Car {
    var name: String
    final var model: String
    
    init(name: String, model: String) {
        self.name = name
        self.model = model
    }
    
    func details() -> (String, String) {
        return (name, model)
    }
}

class Toyota: Car {
    var dom: Date

    init(name: String, model: String, dom: Date) {
        self.dom = dom
        super.init(name: name, model: model)
    }
    
    func toyotaDetails() -> (String, String, Date) {
        let d = super.details()
        return (d.0, d.1, dom)
    }
}


//let t = Toyota(name: "toyota", model: "XC", dom: Date())
//let detail = t.toyotaDetails()
//print(detail.0, detail.1, detail.2, separator: " - ")


class Truck {
    var name: String
//    required init(name: String) {
//        self.name = name
//    }
    
    init(name: String) {
        self.name = name
    }
    
    func print() {
        Swift.print(name, separator: " - ")
    }
}

//let t = Truck(name: "Truck")
//let t = Truck(name: "")

class NewHoland: Truck {
    
    
    
}


let holand = NewHoland(name: "NewHoland")

// Class & Struct


struct School {
    private let age: Int
    private var name: String
    
    init(name: String? = nil, age: Int? = nil) {
//        name = ""
        self.name = name ?? ""
        self.age = age ?? 0
    }
    
    mutating func setName(_ name: String) {
        self.name = name
//        self.age = 9
    }
    
}

//var s = School(name: "name")
var s = School(name: "My Name")
//s.setName("Bal mandir")
//s.name = "Bal mandir"

class Collage {
    var name: String? = nil
    
//    init(name: String) {
//        self.name = name
//    }
}

let c = Collage()
c.name = ""

//c = Collage() // Error


//Defer block

func printName(_ name: String) {
    defer {
        print("Completed")
    }
    defer {
        print("printName")
    }
    
    print("Name: \(name)")
    
}

//printName("Abhi")

//enum

enum Status: String, CaseIterable {
    case success = "a"
    case failure
    case pending
}

for s in Status.allCases {
    print(s.rawValue)
}


