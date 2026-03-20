//
//  StringBasedQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 13/02/26.
//

import Foundation
import OrderedCollections

class StringBasedQuestions {
    
    /// common - means same in all elements
    /// prefix - common part should be a first part of the string
    /// longest - max char who is common in all the elements
    /// longestCommonPrefix - common substring in all elements of the array.
    
    // input - [flower, flow, flier, "floor"]
    
    static func longestCommonPrefix(_ strs: [String]) -> String {
        
        if strs.isEmpty {
            return ""
        }
        
        var common = strs[0] // first element
        
        for i in 1..<strs.count {
            while(!strs[i].hasPrefix(common)) {
                common.removeLast()
                
                if strs.isEmpty {
                    return ""
                }
            }
        }
        
        return common
    }
    
    //longest common suffix - common substring should be in last
    
    static func longestCommonSuffix(_ array: [String]) -> String {
        
        if array.isEmpty { return "" }
        
        var common = array[0]
        
        for i in 1..<array.count {
            while(!array[i].hasSuffix(common)) {
                common.removeFirst()
                if array.isEmpty { return "" }
            }
        }
        return common
    }
    
    //Complexities:
    // Space - O(1) // constant - only storing the common element then updating the same.
    // Time - O(n*k) // n - outer loop, k - inner loop
    
    //MARK: - Valid Parentheses - 20
    
    static func validParentheses(_ str: String) -> Bool {
        if str.isEmpty || str.count < 1 {
            return false
        }
        
        var stack = Stack<Character>()
        
        for i in 0..<str.count {
            let char = Character(str[i])
            print(char)
            
            if char == Character("(") {
                stack.push(Character(")"))
                
            } else if char == Character("{") {
                stack.push(Character("}"))
                
            } else if char == Character("[") {
                stack.push(Character("]"))
                
            } else if stack.isEmpty || stack.pop() != char {
                return false
            }
        }
        
        return stack.isEmpty
    }
    
    // [()] - valid, {({})} - valid, {))} - invalid
    
    static func reverseString(_ string: String) -> String {
        if string.isEmpty {
            return ""
        }
        
//        return string.reversed()
        var reservedString = ""
        var size = string.count-1
        
        for index in stride(from: size, through: 0, by: -1) {
            reservedString.append(string[index])
            size -= 1
        }
        
        return reservedString
    }
    
    
    
}

extension String {
    subscript(_ index: Int) -> String {
        let charArray = Array(self)
        let char = charArray[index]
        return String(char)
    }
}

//inpute -
/**
 []
 [""]
 ["", ""]
 ["", "b"]
 ["", "a", ""]
 */


