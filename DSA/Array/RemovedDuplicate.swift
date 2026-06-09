//
//  RemovedDuplicate.swift
//  DSA
//
//  Created by Abhishek Bagela on 27/04/26.
//

import Foundation

class RemovedDuplicate {
    
    init() {
//        var array = [1,3,9,9,11,14,101]
        var array = [1,3,9,9,11,14,101,101, 133, 145, 167, 200, 230, 230]
        print("BEFORE: ", array)
//        removedDuplicateFromSortedArray(&array)
        removedDuplicateFromSortedArray2(&array)
        print("AFTER: ", array)
    }
    
    //BRUTE Force - O(n2)
    func removedDuplicateFromSortedArray(_ array: inout [Int]) {
        var newArray: [Int] = []
         
        for i in 0..<array.count {
            if !newArray.contains(array[i]) { // contains - O(n)
                newArray.append(array[i])
            } else {
                print(array[i])
            }
        }
         
        array = newArray
    }
    
    //Optimised
    func removedDuplicateFromSortedArray2(_ array: inout [Int]) {
        var newArray = array
        var left = 0
        var right = 1
        
        while left < right {
            if array[left] == array[right] {
                newArray.remove(at: right)
            }
            
            left += 1
            right += 1
        }
        
        array = newArray
    }
    
}


