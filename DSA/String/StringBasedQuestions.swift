//
//  StringBasedQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 13/02/26.
//

import Foundation
import OrderedCollections

class StringBasedQuestions {
    
    init() {
        StringBasedQuestions.validPalindrom2()
    }
    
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
    
    func capitalize(_ str: String) -> String {
        if str.count < 1 {
            return str
        }
        
        var stringArrays: [String] = []
        
        for char in str {
            var word:[Character] = []
            
            print("String(char): \(String(char))")
            if !String(char).isEmpty {
                print("Not empty")
                word.append(char)
            } else {
//                let newWord = String(word.first).capitalized
//                stringArrays.append(newWord + " ")
            }
        }
        print("stringArrays: \(stringArrays)")
        
        
        var finalString = ""
        for str in stringArrays {
            finalString.append(str)
        }
        
        return finalString
    }
    
    static func reverseString11(_ str: inout String) {
        if str.isEmpty {
            return
        }
        
        var strArray = Array(str)
        
        var left = 0
        var right = strArray.count - 1
        
        while left < right {
            let temp = strArray[left]
            strArray[left] = strArray[right]
            strArray[right] = temp
            
            left += 1
            right -= 1
        }
        
        str = String(strArray)
    }
    
    static func reverseWordInString(_ str: inout String) {
        if str.isEmpty { return }
        
        var array = str.split(separator: " ")
        var left = 0
        var right = array.count - 1
        
        while left < right {
            let temp = array[left]
            array[left] = array[right]
            array[right] = temp
            
            left += 1
            right -= 1
        }
        
        str = array.joined(separator: " ") // TO convert an Array<SubString>
        
        // RULE -
    }
    
    static func conversion() {
        let charArray: [Character] = ["A", "B"]
        let str1 = String(charArray)
        
        let array: [String] = ["Abhi", "Bagela"]
        let str = array.joined(separator: " ")
        
        print(type(of: charArray))
        print(type(of: array))
        
        print(type(of: str1))
        print(type(of: str))
        
        print(str1)
        print(str)
        
        print("-----------------------")
        
        let string = "Abhishek"
        let prefix = string.prefix(4)
        let strPrefix = String(prefix)
        print(type(of: prefix))
        print(prefix)
        
        print(type(of: strPrefix))
        print(strPrefix)
    }
    
    static func validPalindrom2() {
        
        let str = "ABCCBA"
        if str.isEmpty { return }
        
        let strArray = Array(str.lowercased())
        
        var left = 0
        var right = strArray.count - 1
        
        while left < right {
            if strArray[left] != strArray[right] {
                print("Not Palindrom")
                return
            } else {
                left += 1
                right -= 1
            }
        }
        
        print("Palindrom")
//        ------- BRUTE FORCE --------

//        var str2 = ""
//        let strArray = Array(str)
//        
//        for i in stride(from: strArray.count-1, through: 0, by: -1) {
//            str2.append(strArray[i])
//        }
//        
//        print(str)
//        print(str2)
//        
//        if str == str2 {
//            print("Palindrom")
//        } else {
//            print("Not Palindrom")
//        }
        
//         ------ In-buid method --------

//        if String(str.reversed()) == str {
//            print("Palindrom")
//        } else {
//            print("Not Palindrom")
//        }
        
        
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


