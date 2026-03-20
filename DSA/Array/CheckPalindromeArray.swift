//
//  CheckPalindromeArray.swift
//  DSA
//
//  Created by Abhishek Bagela on 10/01/26.
//

import Foundation

//Palindrome = if reading upward or backward looks same.

//Ex. 121, AJA ABA, ABCBA,

func isPalindrome(_ array: [Int]) -> Bool {
    if array.count < 1 {
        return false
    }
    
    var left = 0
    var right = array.count-1
    
    while left < right {
        if array[left] != array[right] {
            return false
        }
        
        left += 1
        right -= 1
    }
    return true
}
