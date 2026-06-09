//
//  ReverseString.swift
//  DSA
//
//  Created by Abhishek Bagela on 01/06/26.
//

import Foundation

class ReverseString {
    
    init() {
        let word = "Abhishek Bagela"
        //        let o = reverseWord(word)
        let o = reverseWord2(word)
        print("Reversed word: \(o)")
    }
    
    // String - Array - String - Using simple backward loop
    func reverseWord(_ string: String) -> String {
        
        let array = Array(string)
        var reverseWord: [Character] = []
        
        for i in stride(from: array.count-1, through: 0, by: -1) {
            reverseWord.append(array[i])
        }
        
        return String(reverseWord)
    }
    
    // Two pointer
    func reverseWord2(_ string: String) -> String {
        
        var array = Array(string)
        var left = 0
        var right = array.count-1
        
        while left < right {
            let temp = array[left]
            array[left] = array[right]
            array[right] = temp
            
            left += 1
            right -= 1
        }
        
        return String(array)
        
    }
    
    func reverseStringUsingStringBuiltInMethods(_ string: inout String) {
        if string.isEmpty {
            return
        }

        var left = string.startIndex
        var right = string.index(string.endIndex, offsetBy: -1) //string.endIndex
        
        while left < right {
            
            print("left: ", left)
            print("right: ", right)
         
            string.swapChar(left: left, right: right)
            
            left = string.index(after: left)
            right = string.index(before: right)
        }
        
    }
}

extension String {
    mutating func swapChar(left: String.Index, right: String.Index) {
        let leftChar = String(self[left])
        let rightChar = String(self[right])
        
        self.replaceSubrange(left...left, with: rightChar)
        self.replaceSubrange(right...right, with: leftChar)
    }
}
