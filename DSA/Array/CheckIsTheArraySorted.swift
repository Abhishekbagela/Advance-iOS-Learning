//
//  CheckIsTheArraySorted.swift
//  DSA
//
//  Created by Abhishek Bagela on 16/05/26.
//

import Foundation

func checkIsTheArraySorted(_ array: [Int]) -> Bool {
    
    if array.count <= 1 {
        return true
    }
    
    var previousElement = 0
    
    for i in 0..<array.count-1 {
        if previousElement <= array[i] {
            previousElement = array[i]
        } else {
            return false
        }
    }
    
    return true
}
