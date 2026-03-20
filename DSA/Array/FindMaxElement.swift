//
//  FindMaxElement.swift
//  DSA
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation

//Time: O(n2)
//Space: O(1)

//Brute force
func findMax(_ elements: [Int]) -> Int {
    
    //Not empty or null
    if elements.isEmpty {
        return -1
    }
    
    var max = elements[0]
    
    //If contains only single element
    if elements.count == 1 {
        return max
    }
    
    for i in elements {
        if max < i {
            max = i
        }
    }
    
    return max
}

