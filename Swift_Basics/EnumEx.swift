//
//  EnumEx.swift
//  Swift_Basics
//
//  Created by Abhishek Bagela on 25/05/26.
//

import Foundation

// Final keyword uses

/**
 enum, struct, protocol can't be marked as final
 class  can be marked as final
 */

//final enum Sounds {
//    case Miyaww
//    case Hrrr
//}
//
//final struct Name {
//    
//}
//
//final protocol Sounds {
//    
//}

final class Surname {
    
}


class Animal {
    func sound() {
        print("hrrrr....")
    }
}

class Cat: Animal {
    override func sound() {
        print("Miyawwww...")
    }
}

protocol Q {}

protocol Y: Q {
    func yYourNameIsNotY()
}

struct Z: Y {
    func yYourNameIsNotY() {
        
    }
}

enum U: Y {
    func yYourNameIsNotY() {
        
    }
}

//struct FF: Animal {
//    
//}
//
//enum AA: Animal {
//    
//}

//struct Q {}
//
//struct Y: Q {
//    
//}

// class to struct
//struct Dog: Animal {
    
//}

// struct to struct
//struct Horse: Dog {
//
//}



//enum Animals: Sounds {
//    case Cat(Sounds)
//    case Dog(Sounds)
//}


// RawRepresentable - this is a generic protocol which provide a functionality to return enum case by there raw value if match else nil or return a rawValue by enum case .rawValue.

/**
 Example:
 
 enum Names: RawRepresentable {
    typealias RawValue = String
 
    init?(rawValue: String) {
     
    }
 
    var rawValue: String {
      switch self {
      case .a: "a"
      case .b: "b"
     }
    }
 }
 
 
 */
// MARK: Custom implementation of RawRepresentable

enum A: RawRepresentable {
    case a
    case b
    
    typealias RawValue = String
    
    init?(rawValue: String) {
        switch rawValue {
        case "a":
            self = .a
        case "b":
            self = .b
            
        default:
            return nil
        }
    }
    
    var rawValue: String {
        switch self {
        case .a: "a"
        case .b: "b"
        }
    }
}

