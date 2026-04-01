//
//  BinarySearchQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 27/03/26.
//

import Foundation

class BinarySearchQuestions {
    
    //MARK: Q. 1
    
    func findFirstAndLastOccu(array: [Int], target: Int) -> [Int] {
        
        if array.isEmpty { return [-1, -1] }
        
        let first = firstOccu(array: array, target: target)
        let second = secondOccu(array: array, target: target)
        
        return [first, second]
    }
    
    func firstOccu(array: [Int], target: Int) -> Int {
        var start = 0
        var end = array.count - 1
        var mid = start + (end-start/2)
        
        var answer = -1
        
        while(start <= end) {
            if target == array[mid] {
                answer = mid //
                end = mid - 1 //
                
            } else if target > array[mid] { // right
                start = mid + 1 //
                
            } else { // left
                end = mid - 1 //
            }
            
            mid = start + (end - start / 2) //
        }
        
        return answer
    }
    
    func secondOccu(array: [Int], target: Int) -> Int {
        var start = 0
        var end = array.count-1
        var mid = start + (end-start/2)
        
        var answer = -1
        
        while(start <= end) {
            if target == array[mid] {
                answer = mid
                start = mid + 1
                
            } else if target > array[mid] { // right
                start = mid + 1
                
            } else { // left
                end = mid - 1
            }
            
            mid = start + (end-start/2)
        }
        
        return answer
    }
    
    
    //MARK: Q. 2
    
    typealias Element = Int
    typealias Index = Int
    func findTotalNumberOfOccu(_ array: [Element], _ target: Element) -> Index {
        
        if array.isEmpty { return -1 } // if array nil
        if array.first! == target { return 0 } // if only 1 element present in array
        
        let firstIndex = firstOccu(array: array, target: target) // find first element
        let lastIndex = secondOccu(array: array, target: target) // find last element
        
        
        //Check target element present in the array or not because firstIndex and lastIndex return -1 but because we are adding +1 in totalCoccu formula it return 1.
        if (firstIndex == -1 && lastIndex == -1) {
            return -1
        }
        
        let totalCoccu = (lastIndex - firstIndex) + 1
        return totalCoccu
    }
    
}
