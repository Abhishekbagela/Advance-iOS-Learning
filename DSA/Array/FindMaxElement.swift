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

/* Why - because shorting taken log n to divide the array and O(n) to merge that array and then it
    becomes the nlogn time.

 Time: O(n log n)
 Space - O(n)
*/

func findLargestElement(_ array: [Int]) -> Int {
    if array.isEmpty {
        return 0
    }
    
    let sorted = array.sorted()
    return sorted[array.count-1]
}

//Time: O(n)
//Space: O(1)

func findLargestElementOptimised(_ array: [Int]) -> Int {
    if array.isEmpty {
        return 0
    }
    
    var largetElement = array[0]
    
    for (i,e) in array.enumerated() {
        if e > largetElement {
            largetElement = e
        }
    }
    
    return largetElement
}

// Time - O(2n)
// Space - O(1)

func findSecondLargest(_ array: [Int]) -> Int {
    if array.isEmpty {
        return 0
    }
    
    var largestElement = array[0]
    var secondLargestElement = array[0]
    
    //O(n)
    //first find largest element
    for (i,e) in array.enumerated() {
        if e > largestElement {
            largestElement = e
        }
    }
    
    //O(n)
    //then find second largest element
    for (i,e) in array.enumerated() {
        if e > secondLargestElement && e != largestElement {
            secondLargestElement = e
        }
    }
    
    return secondLargestElement
}

// Time: O(n)
// Space: O(1)

func findSecondLargestOptimised(_ array: [Int]) -> Int {
    
    if array.isEmpty {
        return 0
    }
    
    var fLargest = array[0]
    var sLargest = -1
    
    for (_,e) in array.enumerated() {
        if e > fLargest {
            sLargest = fLargest
            fLargest = e
            
        } else if e < fLargest && e > sLargest {
            sLargest = e
        }
    }
    
    return sLargest
}

func findSecondSmallestOptimised(_ array: [Int]) -> Int {
    if array.isEmpty {
        return 0
    }
    
    var fSmallest = array[0]
    var sSmallest = Int.max
    
    for (_,e) in array.enumerated() {
        if e < fSmallest {
            sSmallest = fSmallest
            fSmallest = e
            
        } else if e > fSmallest && e < sSmallest {
            sSmallest = e
        }
    }
    
    return sSmallest
}
