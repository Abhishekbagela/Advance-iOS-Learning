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

func trueOrFalse(option: @autoclosure ()->Bool) {
    if option() {
        print("true")
    } else {
        print("false")
    }
}

trueOrFalse(option: 2>3)
