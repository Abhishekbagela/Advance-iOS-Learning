//
//  findOccurenceOfElement.swift
//  DSA
//
//  Created by Abhishek Bagela on 17/02/26.
//

import Foundation

//Hashing - storing and fetching - first store the elements using hashing and then fetch.

func findOccurenceOfElement(_ array: [Int]) -> [Int] {
    
    var map: [Int:Int] = [:]
    
    for i in 0..<array.count {
        print(array[i])
        map[array[i], default: 0] += 1
    }
    
    return map.values.map({$0})
}

// [2,5,3,7,4,5,2,1,4,7,8]
//22
//55
//3
//77
//44
//1
//8

