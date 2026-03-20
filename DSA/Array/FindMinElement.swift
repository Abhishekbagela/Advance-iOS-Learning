//
//  FindMinElement.swift
//  DSA
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation

func findMin(_ elements: [Int]) -> Int {
    //Not empty or null
    if elements.isEmpty {
        return -1
    }
    
    var min = elements[0]
    
    //If contains only single element
    if elements.count == 1 {
        return min
    }
    
    for i in elements {
        if min > i {
            min = i
        }
    }
    
    return min
}
