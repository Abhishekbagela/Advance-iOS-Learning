//
//  IsPalindrom.swift
//  DSA
//
//  Created by Abhishek Bagela on 02/07/26.
//

import Foundation

class IsPalindrom {

    init() {
//        let s = "A man, a plan, a canal: Panama" //"0P"
//        let o = isPalindrome(s)
//        let o = isPalindromeOpt(s)
//        print("Is Palindrome", o)
        let nums = [4,1,2,1,2]
        let o = singleNumber(nums)
        print("Lowest frequency", o)
    }
    
    func isPalindrome(_ s: String) -> Bool {
    
        if s.isEmpty { return true }
        
        let array = Array(s.lowercased())
        
        var newArray: [String] = []
        
        for i in 0..<array.count {
            if !array[i].isSymbol && !array[i].isPunctuation && array[i] != " " {
                newArray.append(String(array[i]))
            }
        }
        
        var reversedArray = [String]()
        
        for j in stride(from: newArray.count-1, through: 0, by: -1) {
            reversedArray.append(String(newArray[j]))
        }
        
        if newArray == reversedArray {
            return true
        }
        
        print(newArray)
        print(reversedArray)
        
        return false
    }
    
    func isPalindromeOpt(_ s: String) -> Bool {
        if s.isEmpty { return true }
        
        var newArray: [String] = []
        
        for ch in s {
            if !ch.isSymbol && !ch.isPunctuation && ch != " " {
                newArray.append(String(ch).lowercased())
            }
        }
        
        var left = 0
        var right = newArray.count-1
        
        print(newArray)
        
        while left < right {
            if newArray[left] == newArray[right] {
                left += 1
                right -= 1
            } else {
                return false
            }
        }
        
        return true
    }
    
    // Find single number in array
    func singleNumber(_ nums: [Int]) -> Int {
        
        if nums.isEmpty { return 0 }
        
        var map: [Int:Int] = [:]
        
        for n in nums {
            if let found = map[n] {
                map[n] = found + 1
            } else {
                map[n] = 1
            }
        }
        
        print(map)
        
        var lowFreq: [Int:Int] = [0:Int.max]
        
        for (n,f) in map {
            if let lf = lowFreq[n], lf > f {
                lowFreq[n] = f
            }
        }
        
        return lowFreq.keys.first ?? 0
    }
}
