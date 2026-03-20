//
//  SlidingWindowAlgo.swift
//  DSA
//
//  Created by Abhishek Bagela on 13/01/26.
//

import Foundation

//Sliding Window - it is a algo. with create a sub array from an array of any size like 4,4,2,3 it can be anything that size called window. and we slid that window upward or backward. that called sliding window. which is a subarray of array.

// Space Complexity: O(n)

// Time Complexity: O(n)

func slidingWindow(_ array: [Int], windowSize: Int) {
    var current: Int = 0
    
    //First will take the sum of first window elements or subarray
    for i in 0..<windowSize {
        current += array[i]
    }
    
    //Max sum
    var max = current

    //
    for i in 0..<array.count - windowSize {
        current = array[i]
    }
    
}

//array = [1,3,5,7,3,5,23,54,87,34], k = 5, size of window

//first window = [1,3,5,7,3]
//second window = [3,5,7,3,5]
//third window = [5,7,3,5,23]
//fourth window = [7,3,5,23,54]
//fifth window = [3,5,23,54,87]
//sixth window = [5,23,54,87,34]

//




