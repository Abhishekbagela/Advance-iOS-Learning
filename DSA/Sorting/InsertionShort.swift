//
//  InsertionShort.swift
//  DSA
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

class InsertionShortDemo {
    
    // array = [3,5,1,2,8,6,3]
    
    // col 1 = 5
    // row = 5 < 3 = false
    // col 2 = 1
    // row =
    
    func insertionShort(_ array: inout [Int]) {
        if array.isEmpty { return }
        
        for i in 1..<array.count {
            var j = i
            while (j>0 && array[j] < array[j-1]) {
                array.swap(j, j-1)
                j -= 1
            }
        }
    }
    
}











// Insertion short practise - friday 20

class Practise {
    // Time and Space complexity
    // Time - o(n2) # it loops twice one for element iterate another for comparison
    // Space - o(n) #Because it uses in-place shorting do not create any new array just swap values
    
    func insertionShort(_ array: inout [Int]) {
        
        // step 1 - check array not null
        if array.isEmpty { return }
        
        // step 2 - iterate every element of array to compare with
        for i in 1..<array.count {
            // step 3 - take a variable and store i value in it to compare with past elements to swap element with
            
            var j = i
            // step 4 - run loop to check all previous elements to compare if current element is small with previous element then swap with it and do this till it goes to its correct position if the current element is bigger the previous one then break the loop because its already in its correct position
            while(j>0 && array[j] < array[j-1]) {
                
                // step 5 - if the if condition matches then swap the elements
                let temp = array[j]
                array[j] = array[j-1]
                array[j-1] = temp
                
                j -= 1 // decrement to reverse the array(for checking the previous elements)
            }
        }
    }
    
    
}

















