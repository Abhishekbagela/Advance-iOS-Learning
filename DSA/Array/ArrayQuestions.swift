//
//  ArrayQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 29/03/26.
//

import Foundation
import OrderedCollections

class ArrayQuestions {
    init() {
        var nums = [0,1,2,2,3,0,4,2]//[0,0,1,1,1,2,2,3,3,4] //[1,1]
        //        let o = removeDuplicates(&nums)
        //        let o = removeDuplicatesUsing2Pointer(&nums)
        //        let o = removeDuplicatesUsing2PointerOptimized(&nums)
        let val = 2
//        let o = removeElement(&nums, val)
//        print(o)
    }
    
    // Time: O(n2), Space: O(n)
    func removeDuplicates(_ nums: inout [Int]) -> Int {
        var map: [Int:Int] = [:] // O(n)
        
        for i in stride(from: array.count-1, to: -1, by: -1) { // O(n)
            if let _ = map[nums[i]] {
                nums.remove(at: i) // O(n)
            } else {
                map[nums[i]] = i
            }
        }
        
        return nums.count
    }
    
    // Time: O(n2), Space: O(1)
    func removeDuplicatesUsing2Pointer(_ nums: inout [Int]) -> Int {
        
        var left = 0
        var right = left + 1
        
        while left < right && right <= nums.count - 1 { // O(n)
            if nums[left] == nums[right] {
                nums.remove(at: right) // O(n)
            } else {
                left += 1
                right += 1
            }
        }
        
        return nums.count
    }
    
    // Time: O(n), Space: O(1)
    // This is also a 2 pointer approach (i,j pointers)
    func removeDuplicatesUsing2PointerOptimized(_ nums: inout [Int]) -> Int {
        var i = 0
        
        for j in 1..<nums.count {
            if nums[i] != nums[j] {
                i += 1
                nums[i] = nums[j]
            }
        }
        
        print(nums)
        
        return i + 1
    }
    
    // leetcode = 27. Remove Element
    func removeElement(_ nums: inout [Int], _ val: Int) -> Int {
        var i = 0
        
        for j in 0..<nums.count {
            if nums[j] != val {
                let temp = nums[i]
                nums[i] = nums[j]
                nums[j] = temp
                i += 1
            }
        }
        
        return i
    }
    
    
    func plusOne(_ digits: [Int]) -> [Int] {
        var strNum = ""
        
        for i in 0..<digits.count {
            strNum.append(String(digits[i]))
        }
        
        if let intNum = Int(strNum) {
            let newNum = intNum + 1
            return Array(String(newNum).compactMap { Int(String($0))})
        } else {
            return []
        }
    }
    

    func moveZerosToEnd(_ array: inout [Int]) {

      //base case
      if array.count <= 1 { // O(n)
        return
      }
      
      // find Zeros
      
      var zerosIndexes: [Int] = []
      
      for i in 0..<array.count {
        if array[i] == 0 {
          zerosIndexes.append(i)
        }
      }
      
      // Remove zeros from array
      
      for (i,e) in zerosIndexes.enumerated() {
        array.remove(at: e)
      }
      
      // add zeros to end of the array
      
      for _ in 0..<zerosIndexes.count {
        array.append(0)
      }
      
    }
    
    
    // Brute force
    // Time Complexity -
    // Space Complexity -
    
    func findUnion(_ arr1: [Int], _ arr2: [Int]) -> [Int] {
      var set: OrderedSet<Int> = []
      
      for ele in arr1 {
          set.append(ele)
      }
      
      for ele in arr2 {
          set.append(ele)
      }
      
      return Array(set)
    }
    
    // Optimized
    // Time Complexity - O(2n+2n)
    // Space Complexity -
    
    
    func findUnionOpti(_ arr1: [Int], _ arr2: [Int]) -> [Int] {
        var union: [Int] = []
        
        let n1 = arr1.count
        let n2 = arr2.count
        var p1 = 0
        var p2 = 0
        
        while (p1 < n1 && p2 < n2) {
            if arr1[p1] <= arr2[p2] {
                if union.count == 0 || union.last != arr1[p1] {
                    union.append(arr1[p1])
                }
                p1 += 1
            } else {
                if union.count == 0 || union.last != arr2[p2] {
                    union.append(arr2[p2])
                }
                p2 += 1
            }
        }
        
        while (p1 < n1) {
            if union.count == 0 || union.last != arr1[p1] {
                union.append(arr1[p1])
            }
            p1 += 1
        }
        
        while (p2 < n2) {
            if union.count == 0 || union.last != arr2[p2] {
                union.append(arr2[p2])
            }
            p2 += 1
        }
        
        return union
    }
    
}
