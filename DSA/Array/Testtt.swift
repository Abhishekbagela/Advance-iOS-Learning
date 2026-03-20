//
//  Testtt.swift
//  DSA
//
//  Created by Abhishek Bagela on 19/02/26.
//

import Foundation

// [1,1,2]

func removeDuplicates(_ nums: inout [Int]) -> Int {
    var last = 0
    for i in 0..<nums.count {
        if nums[i] == last {
            nums[i+1] = -1
        }
        last = nums[i]
    }
    
    var positiveNums: [Int] = []
    for i in 0..<nums.count {
        if nums[i] >= 0 {
            positiveNums.append(nums[i])
        }
    }
    
    return positiveNums.count
}
