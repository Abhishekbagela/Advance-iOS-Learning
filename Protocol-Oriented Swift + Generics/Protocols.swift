//
//  Protocols.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 19/01/26.
//

import Foundation

protocol Printable {
    func printName(_ name: String)
}

protocol Writable {
    func write(_ desc: String)
}

//Default implementation
extension Printable {
    func printName(_ name: String) {
        print(name)
    }
}

//Protocol composition
typealias PrintWithWrite = Printable & Writable

class Print: PrintWithWrite {
    func write(_ desc: String) {
        print("Written \(desc)")
    }
//    func printName(_ name: String) {
//        print(name)
//    }
}

// Check if class conforms to protocol

class Write: Writable {
    func write(_ desc: String) {
        print("write: \(desc)")
    }
}

//Generic Protocol
protocol ProtocolAddition {
    associatedtype type
    
    func add(f: type, s: type) -> type
}

class Addition: ProtocolAddition {
    typealias type = Int
    
    func add(f: Int, s: Int) -> Int {
        return f + s
    }
}

class StrAddition: ProtocolAddition {
    typealias type = String
    func add(f: String, s: String) -> String {
        return f + " " + s
    }
}

extension Test {
//    var fullName: String = "fullName" // stored prop can not be declared
    
    
}

protocol Test {
    var name: String { get set } //Computed props
    
    func getName() -> String // Methods
    
//    var fullName: String = "fullName" // stored prop can not be declared
    
//    enum Nametype { // enum can not be declared
//        case full
//        case first
//        case last
//    }
    
//    class Behaviours { // class can not be declared
//
//    }
    
//    struct Propes { // struct can not be declared
//
//    }
}
