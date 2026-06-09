//
//  DelegateDesignPattern.swift
//  Design Patterns
//
//  Created by Abhishek Bagela on 28/05/26.
//

import Foundation

//protocol TextFieldDelegate: AnyObject {
////    var resultHandler: () -> Int {get set}
//    func didTextFieldTapped() -> Int
//}


//class TextFieldManager {
//    
//    weak var delegate: TextFieldDelegate?
//    var result = 0
//    
//    func didTextFieldChange() {
//        self.result = delegate?.didTextFieldTapped() ?? 0
//        print("resultDeclared: \(result)")
////        if let result = delegate?.resultHandler() {
////            print("resultDeclared: \(result)")
////            self.result = result
////        }
//    }
//    
//}
//
//class TextFieldHandler: TextFieldDelegate {
//    
////    var resultHandler: () -> Int = { return 0 }
//    
//    func didTextFieldTapped() -> Int {
//        print("didTextFieldTapped")
//        return 1
////        resultHandler = {
////            return 1
////        }
//    }
//}

// Trade offs - Delegation with struct



protocol TextFieldDelegate {
    func didTextFieldTapped() -> Int
}

struct TextFieldManager {
    
    var delegate: TextFieldDelegate?
    var result = 0
    
    mutating func didTextFieldChange() {
        self.result = delegate?.didTextFieldTapped() ?? 0
        print("resultDeclared: \(result)")
    }
    
}

struct TextFieldHandler: TextFieldDelegate {
    
    func didTextFieldTapped() -> Int {
        print("didTextFieldTapped")
        return 1
    }
}
