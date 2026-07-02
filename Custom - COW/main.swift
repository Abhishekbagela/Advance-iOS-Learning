//
//  main.swift
//  Custom - COW
//
//  Created by Abhishek Bagela on 01/07/26.
//

import Foundation

// Create a reference type to hold a shared state

final class Storage<T> {
    var value: T
    
    init(value: T) {
        self.value = value
    }
}

struct Box<T> {
    
    private var storage: Storage<T>
    
    init(value: T) {
        storage = Storage(value: value)
    }
    
    var value: T {
        
        get {
            return storage.value
        }
        
        set {
            //isKnownUniquelyReferenced - it will check that the data mutation should not happed in
            // the same storage class instead create new object and assign that to the reference.
            if !isKnownUniquelyReferenced(&storage) {
                print("Modified object")
                storage = Storage(value: newValue)
            } else {
                print("Modified object")
                storage.value = newValue
            }
        }
    }
}

var original = Box(value: "Initial Value")
var copy = original

print(original.value)
print(copy.value)

//copy.value = "Modified Data"
original.value = "Modified Data"

print(original.value)
print(copy.value)

