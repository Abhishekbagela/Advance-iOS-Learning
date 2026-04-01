//
//  SelectionSort.swift
//  DSA
//
//  Created by Abhishek Bagela on 19/02/26.
//

import Foundation

extension Shorting {
    //it is a in-place shoring algo that require only 0(1) time space.
    
    //Step 1 - Find the minimum
    // Step 2 - Swap it first element
    
    //func selectionSort(_ nums: inout [Int]) {
    //
    //    if nums.isEmpty { return }
    //
    //    for i in 0...nums.count-2 {
    //        var min = i // let suppose first element is the smallest element for now.
    //
    //        for j in i+1..<nums.count {
    //            if nums[j] < nums[min] {
    //                min = j
    //            }
    //        }
    //
    //        print("Min \(i) - \(min)")
    //
    //        nums.swapAt(i, min)
    //    }
    //}
    
    // 32,4,53,23,56,21,23,4,52,5
    
    // 1: Find and select the smallest element
    // 2: Swap it with first element of unsorted array.
    
    func selectionShort(array: inout [Int]) {
        
        if array.isEmpty { return }
        
        for i in 0...array.count - 2 {
            var min = i
            
            for j in i+1...array.count - 1 {
                if array[min] > array[j] {
                    min = j
                }
            }
            
            array.swap(min, i)
        }
    }
    
}

















