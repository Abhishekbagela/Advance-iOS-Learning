//
//  ReverseArray_InPlace.swift
//  DSA
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation

//To pointer algo.

extension Array {
//    mutating func swap(_ leftIndex: Int, _ rightIndex: Int) {
//        let temp = self[leftIndex]
//        self[leftIndex] = self[rightIndex]
//        self[rightIndex] = temp
//    }
}

func reverseArrayInPlace(_ elements: inout [Int]) {
    var left = 0 //index
    var right = elements.count-1 //index
    
    while left < right {
        elements.swapAt(left, right)
        left += 1
        right -= 1
    }
}
