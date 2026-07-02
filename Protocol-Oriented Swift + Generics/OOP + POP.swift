//
//  OOP + POP.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 30/06/26.
//

import Foundation



class Base {
    func printName() {
        print("Class Name: \(Self.self)")
    }
    
    init() {
        printName()
    }
}

class Child: Base {
    
    // here the Child class extends the Base class so the printName function will be called on
    // Child class.
    
    // we can override to implement custom behavior.
    
    override func printName() {
        print("Here in child class: \(Self.self)")
    }
}
protocol Runnable {
    func run()
}

protocol Flyable {
    func fly()
}

typealias RunAndFly = Runnable & Flyable

class Hen: RunAndFly {
    init() {
        run()
        fly()
    }
    
    func run() {
        print(Self.self, ":can run")
    }
    
    func fly() {
        print(Self.self, ":can fly")
    }
}

class Bird: Flyable {
    func fly() {
        print("Bird is flying")
    }
}

extension Runnable {
    func run() {
        print("default run")
    }
}

extension Flyable {
    func fly() {
        print("default fly")
    }
}

class Ostrich: RunAndFly {}

// Runnable & Flyable or RunAndFly can be passed both
func runFly(action: RunAndFly) {
    action.run()
    action.fly()
}
