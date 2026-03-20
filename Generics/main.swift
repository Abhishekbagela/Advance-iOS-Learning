//
//  main.swift
//  Generics
//
//  Created by Abhishek Bagela on 02/03/26.
//

import Foundation

protocol MathProtocol {
    associatedtype Item
    
    func add(a: Item, b: Item) -> Item
}

class Box<T>: MathProtocol {
    typealias Item = T
        
    private var value: T
    init(value: T) {
        self.value = value
    }
    
    func getValue() -> T {
        return value
    }
    
    func add(a: Item, b: Item) -> Item {
        return a + b
    }
}

struct Test<T> {
    let value: T
}

//let box = Box<Int>(value: 23)
//let box = Box()
//box.add(a: <#T##Box.Item#>, b: <#T##Box.Item#>)
//print(box.getValue())
//print(type(of: box))

let test1 = Test(value: 9)
let test2 = Test(value: "Name")
