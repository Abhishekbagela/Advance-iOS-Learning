//
//  QuickSort.swift
//  DSA
//
//  Created by Abhishek Bagela on 16/05/26.
//

import Foundation

func quickSort(_ array: inout Array<Int>, _ s: Int, _ e: Int) {
    
    //base case
    if s >= e {
        return
    }
    
    // put pivot to there right position
    let p = partition(&array, s, e)
    
    // left part sort
    quickSort(&array, s, p-1)
    
    // right part sort
    quickSort(&array, p+1, e)
}

func partition(_ array: inout Array<Int>, _ s: Int, _ e: Int) -> Int {
    let pivot = array[s]
    var count = 0
    
    // find how many numbers are smaller then the pivot
    for i in s+1...e {
        if array[i] <= pivot {
            count += 1
        }
    }
    
    // place the pivot to there exact location
    let pivotIndex = s + count // to point the next element of all the small element
    array.swapAt(s, pivotIndex)
    
    var left = s
    var right = e
    
    // now all the elements who is smaller then the pivot sent to left and larger to right.
    while (left < pivotIndex && right > pivotIndex) {
     
        while array[left] <= pivot {
            left += 1
        }
        
        while array[right] > pivot {
            right -= 1
        }
        
        if (left < pivotIndex && right > pivotIndex) {
            array.swapAt(left, right)
            left += 1
            right -= 1
        }
    }
    
    return pivotIndex
}





func quickSort2(array: inout [Int], start: Int, end: Int) {
    
    if start >= end {
        return
    }
    
    let partition = partition2(array: &array, start: start, end: end)
    
    quickSort2(array: &array, start: start, end: partition-1)
    quickSort2(array: &array, start: partition+1, end: end)
    
}


func partition2(array: inout [Int], start: Int, end: Int) -> Int {
    
    let pivot = array[start]
    var count = 0
    
    for i in start+1...end {
        if array[i] < pivot {
            count += 1
        }
    }
    
    let pivotIndex = start + count
    array.swapAt(start, pivotIndex)
    
    var left = start
    var right = end
    
    while left < pivotIndex && right > pivotIndex {
        while array[left] <= pivot {
            left += 1
        }
        
        while array[right] > pivot {
            right -= 1
        }
        
        if left < pivotIndex && right > pivotIndex {
            array.swapAt(left, right)
            left += 1
            right -= 1
        }
    }
    
    return pivotIndex
}



















