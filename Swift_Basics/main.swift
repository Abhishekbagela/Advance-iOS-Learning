//
//  main.swift
//  Swift_Basics
//
//  Created by Abhishek Bagela on 13/04/26.
//

import Foundation

class SwiftBasics {
    
    init() {
        // SET
        
        let set1: Set<Int> = [1,2,3,2,3,4,5,4,3,2]
        let set2: Set<Int> = [1,2,3]
        print(set1.contains(set2))
        print(set1.union(set2))
        print(set1.intersection(set2))
        print(set1.isSuperset(of: set2))
    }
    
}

class LazyExample {
    
    init() {
        lazy var name = "Abhishek"
        print(name)
    }
    
    
    
    
}

//_ = LazyExample()
//_ = SwiftBasics()
_ = ClassAndStruct()
