//
//  BubbleShort.swift
//  DSA
//
//  Created by Abhishek Bagela on 20/02/26.
//

import Foundation

/**
 MARK: Bubble short
 
 In bubble short we compare to adjucent elements to check are the first element is smaller then second one.
 
 if yes then we replace second with first.
 
 */

// array = 1,4,2,6,4,,8,5,2

func bubbleShort(array: inout [Int]) {
    if array.isEmpty { return }
    let n = array.count
    
    for i in 0..<n-1 {
        for j in 0..<n-i-1 {
            if array[j] > array[j+1] {
                array.swapAt(j, j+1)
            }
        }
    }
}
