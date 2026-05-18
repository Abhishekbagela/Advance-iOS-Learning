//
//  main.swift
//  Clousers
//
//  Created by Abhishek Bagela on 29/01/26.
//

import Foundation


//@autoclosure - it is a special type of closure that automatically wraps an expression into a closure

//func testAutoclosure(_ action: @autoclosure () -> Bool) {
//    if action() {
//        print("True")
//    } else {
//        print("False")
//    }
//}
//
//
//let isTrue: Bool = true
//testAutoclosure(isTrue)

//func trueOrFalse(option: @autoclosure ()->Bool) {
//    if option() {
//        print("true")
//    } else {
//        print("false")
//    }
//}
//
//trueOrFalse(option: 2>3)

let name = { (name: String) in
    print("You name is:", name)
}

//name("Abhishek Bagela")

let sum = { (a: Int, b: Int) -> Int in
    return a + b
}

let add: ((Int, Int) -> Int) = { num1, num2 in
    return num1 + num2
}

func addition(_ a: Int,_ b: Int) -> Int {
    return sum(a, b) // closuer calling
}

let add2: ((Int, Int) -> Int) = addition

func subtract(_ a: Int, _ b: Int) -> Int {
    return a - b
}

//print("add2 is:", add2(88, 99))
//print("add is:", add(44, 66))
//print("addition is:", addition(22, 44))
//print("sum is:", sum(1, 2))
//print("subtract is:", subtract(1, 2))


let greet = { (name: String) -> String in
    return "Hello \(name)"
}

//print(greet("abhi"))

let greet2 = { (name: String) in //Infer type
    return "Hello Ji, \(name)"
}

//print(greet2("abhi"))

let greet3 = { (name: String) in
    "Hello again \(name)"
}

//print(greet3("Abhishek"))

let greet4: (String) -> String = { "Hello \($0)" }
let greet5 = { (name: String) in "Hello ki, Hal he \(name) ji" }

//print(greet4("Abhishek"))

struct Message {
    let text: String
}

struct Comment {
    let text: String
}


func fetchMessage(messageId: String, completion: ([Message]) -> Void) {
    let messages = [Message]()
    completion(messages)
}

func fetchComments(completion: ([Comment]) -> Void, commentId: String) {
    let messages = [Comment]()
    completion(messages)
}

//fetchMessage { messages in //trailing closure
//    print(messages)
//}

fetchMessage(messageId: "101") { messages in
    print(messages)
}

fetchComments(completion: { comments in
    print(comments)
}, commentId: "commentId")
