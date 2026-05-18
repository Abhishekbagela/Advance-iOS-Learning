//
//  ClassAndStruct.swift
//  Swift_Basics
//
//  Created by Abhishek Bagela on 03/05/26.
//

import Foundation

struct User {
    var name: String
    
    mutating func updateName(_ name: String) {
        self.name = name
    }
}

class Person {
    var name: String
    init(name: String) {
        self.name = name
    }
}

//class ClassAndStruct {
//    
//    init() {
////        let u = User(name: "User")
//        var u = User(name: "User")
////        u.name = "New User name" not allowed - due to its immutable nature
//        
//        u.updateName("New User name")
//        
//        print("User Name:", u.name)
//        
//        
//        let p = Person(name: "Person")
//        p.name = "Person new name"
////        p = Person(name: "New Person Object") not allowed - due to the object is declared as constant
//        
//    }
//        
//}
 
//struct GreetingStruct {
//    var completion: (()->String)?
//    
//    mutating func updateName(_ name: String) {
//        completion = {
//            return "Hello Ji' \(name)"
//        }
//    }
//}
//
//struct ClassAndStruct {
//    
//    init() {
//        var greet = GreetingStruct()
//        greet.updateName("Abhishek")
//        guard let o = greet.completion?() else { return }
//        print("ClassAndStruct Output:", o)
//        greet.completion = nil
//    }
//}


class ClassAndStruct {
    
    init() {
        
        // Higher Order function
        
//        // map - it transform the collections
//        let nums = [1,2,3,4,5]
//        let o = nums.map({ $0 % 2 == 0 })
//        print(o)
//        
//        // filter - keep the values whose satisfy the condition
//        let o2 = nums.filter({$0 % 2 == 0})
//        print(o2)
//        
//        // reduce - it will merge all the elements of collection
//        let o3 = nums.reduce(0, +)
//        let o4 = nums.reduce(0) { $0 + $1 } // same result as o3
//        print(o3)
//        print(o4)
        
        
        let users = ["Abhi", "Ravi", "Anju"]
        let courses = ["Commerce", "Bio", "Math"]
        
        
        
//        let paired = zip(users, courses)
//        print(paired)
        
//        zip(users, courses).forEach { user, course in
//            print(user, course)
//        }
//        
//        for (user, course) in zip(users, courses) {
//            print(user, course, terminator: "->")
//        }
//        print("")
    }
    
    
}
