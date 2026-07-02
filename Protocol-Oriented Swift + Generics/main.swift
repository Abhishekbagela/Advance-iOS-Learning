//
//  main.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 17/12/25.
//

import Foundation

//protocol ParentProtocol {
//    func parent() //dynamic dispatch
//}
//
//
//extension ParentProtocol {
//    func parent() {
//        print("parent - extension ParentProtocol (default)") //static dispatch
//    }
//    
//    func extendedParent() {
//       print("extendedParent - extension ParentProtocol (default)") //static dispatch
//    }
//}




//struct Child: ParentProtocol {
//    func parent() {
//        print("parent - Child")
//    }
//    
//    func extendedParent() {
//        print("extendedParent - Child")
//    }
//}


//let c = Child()
//c.parent()
//c.extendedParent()

//let w = Write()
//p.printName("Hello")
//p.write("Namespace")

//if w is Printable {
//    print("confirms")
//} else {
//    print("don't confirms")
//}

//let addition = Addition()
//print(addition.add(f: 3, s: 43))

//let strAddition = StrAddition()
//print(strAddition.add(f: "Abhishek", s: "Bagela"))


//How to get abstract class like behaviour in swift while swift don't have abstract class

// we can do this using 2 ways

//1 - Protocol

//protocol Shape {
//    var name: String { get }
////    func area() -> Double
//}
//
//class Circle: Shape {
//    final var name: String = "Circle"
//    var radius: Double
//    
//    init(radius: Double) {
//        self.radius = radius
//    }
//    
//    final var giveEnteredRadius: Double {
//        return radius
//    }
//    
//    final func area() -> Double {
//        return Double.pi * radius * radius
//    }
//    
//    private func test() {
//        print("xcxxc private test")
//    }
//}
//
//class Square: Circle {
//    
//    func printParentName() {
//        print(super.area())
//        print(super.name)
//    }
//    

    
    //Private method override not allowed
//    override func test() {
//        
//    }
    
    //final method override not allowed
//    final func area() -> Double {
//        return Double.pi * radius * radius
//    }
    
    //final stored prop override not allowed
//    final var name: String = "Circle"
    
    //final compoted prop override not allowed
    //    override var giveEnteredRadius: Double {
    //        return super.radius
    //    }
//}

//let c = Square(radius: 5.4)
//c.printParentName()


//2- Using inheritance with fetalError()

//class Female {
//    func name() {
//        fatalError("Override it else it will crash the app")
//    }
//}
//
//class Raavi: Female {
//    override func name() {
//        print("override name")
//    }
//}

//let r = Raavi()
//r.name()

//class Vijay {
//    
//}
//
//class Deepak {
//    
//}
//
//class Abhishek: Vijay, Deepak {
//    
//}

//protocol Fly {
//    func flying()
//}
//
//extension Fly {
//    func flying() {
//        print("Fly flying")
//    }
//}
//
//protocol Flayer {
//    func flying()
//}
//
//extension Flayer {
//    func flying() {
//        print("Flayer flying")
//    }
//}
//
//class Bird: Fly, Flayer {
//    
//    func flying() {
//        print("Bird flying")
//    }
//}
//
//var b = Bird()
//(b as Fly).flying()
//(b as Flayer).flying()


//@objc protocol Name {
//    func name() -> String
//    @objc optional func getFullName() -> String
//}
//
//protocol Other {
//    func getType() -> String
//    func getRawType() -> String
//}
//
//extension Other {
//    func getRawType() -> String {
//        
//    }
//}
//
//class Gender: Name, Other {
//    func getType() -> String {
//        <#code#>
//    }
//    
//    func name() -> String {
//        <#code#>
//    }
//    
//    func getFullName() -> String {
//        <#code#>
//    }
//}
//
////extension Name {
////    func getFullName() -> String {
////        return "default"
////    }
////}
//
//struct TestImpl: Other {
//    func getType() -> String {
//        
//    }
//    
//    
//}
//
//enum AlertError: Other {
//    func getType() -> String {
//        
//    }
//}
//
////enum MyName: Name {
////    
////}
//
//protocol AdditionProtocol {
//    associatedtype Item
//    
//    func add(_ a: Item, _ b: Item) -> Item
//}
//
//struct DecimalNumber: AdditionProtocol {
//    typealias Item = Int
//    
//    func add(_ a: Int, _ b: Int) -> Int {
//        
//    }
//}
//
//struct FractionNumber: AdditionProtocol {
//    typealias Item = Double
//    
//    func add(_ a: Double, _ b: Double) -> Double {
//        
//    }
//}
//
//struct Strings: AdditionProtocol {
////    typealias Item = <#type#>
//    
////    typealias Item = String
//    
////    func add(_ a: String, _ b: String) -> String {
////        
////    }
//    
//    func add(_ a: String, _ b: String) -> String {
//        <#code#>
//    }
//}
//
//
//func addition<T>(a: inout T, b: inout T) {
//    let temp = a
//    b = a
//    a = temp
//}
//
//var a = 1
//var b = 2
//
////addition(a: &a, b: &b)
//
//protocol Props {
////    var name: String = ""
//    var name: String {get set}
//    var fullName: String { get set }
//}
//
//extension Props {
////    var name: String = ""
//}
//
//class PropsImpl: Props {
//    
//    var name: String = ""
//
//    var fullName: String {
//        get {
//            name + " surname"
//        }
//        set {
//            name = newValue + " surname"
//        }
//    }
//}

//_ = Base()
//_ = Child()
//_ = Hen()
runFly(action: Ostrich())
