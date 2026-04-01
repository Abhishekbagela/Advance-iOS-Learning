//
//  BinarySearchExample.swift
//  DSA
//
//  Created by Abhishek Bagela on 21/03/26.
//

import Foundation

class BinarySearchExample {
    
    // let binarySearchArray = [2,3,4,5,8,90]
    
    // 4 then again find the mid and continue
    static func binarySearch(_ array: [Int], searchItem: Int) -> Int {
        if array.isEmpty { return -1 }
        
        var startIndex = 0
        var endIndex = array.count-1
        
        // 1 find the mid
//        var midIndex = (startIndex + endIndex) / 2
        
        //formula to find mid = startIndex + (startIndex  -startIndex / 2)
        var midIndex = startIndex + (endIndex - startIndex / 2)
        
        while (startIndex <= endIndex) {
            print("midIndex \(midIndex)")
            // 2 compare element with mid if true return index
            if array[midIndex] == searchItem {
                return midIndex
                
                // 3 and decide the part left or right
            } else if searchItem > array[midIndex] {
                //right
                startIndex = midIndex + 1
                
            } else {
                //left
                endIndex = midIndex - 1
            }
            
            midIndex = startIndex + (endIndex - startIndex / 2)
        }
        
        return -1
    }
}
