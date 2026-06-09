//
//  StringBasics.swift
//  DSA
//
//  Created by Abhishek Bagela on 10/04/26.
//

import Foundation


class StringBasics {
    
    init() {
        
//        let name = "Abhishek"
        
        //        print(name)
        
        //        for c in name {
        //            print(c, terminator: "") // terminator help us to print all the elements in same line
        //        }
        //        print()
        
        //        let indexOfI = name.index(name.startIndex, offsetBy: 3)
        //        print(type(of: indexOfI))
        //        print(name[indexOfI])
        
        //        var greeting = "hello world, good day"
        
        //        let hIndex = greeting.startIndex
        //        greeting.replaceSubrange(hIndex...hIndex, with: "H")
        //
        //        let wIndex = greeting.index(hIndex, offsetBy: 6)
        //        greeting.replaceSubrange(wIndex...wIndex, with: "W")
        //
        //        let gIndex = greeting.index(wIndex, offsetBy: 7)
        //        greeting.replaceSubrange(gIndex...gIndex, with: "G")
        //
        //        let dIndex = greeting.index(gIndex, offsetBy: 5)
        //        greeting.replaceSubrange(dIndex...dIndex, with: "D")
        
        //        print(greeting)
        
        //        if greeting.isEmpty {
        //            print("Empty String")
        //            return
        //        }
        //
        //        // String -> Array
        //        var strArray = Array(greeting)
        //
        //        // Char -> String -> Uppercase -> Char
        //        strArray[0] = Character(String(strArray[0]).uppercased())
        //
        //        for i in 0..<strArray.count {
        //            if strArray[i] == " " && i < strArray.count - 1 {
        //                strArray[i+1] = Character(String(strArray[i+1]).uppercased())
        //            }
        //        }
        //
        //        // Array -> String
        //        greeting = String(strArray)
        //
        //        print(greeting)
        
        //        var greeting = "hello world, good day"
        
        // Reverse a string
        
        //        for ch in greeting.reversed() {
        //            print(ch, terminator: "")
        //        }
        //        print("")
        
        //        let strArray = Array(greeting)
        //
        //        for i in stride(from: strArray.count - 1, through: 0, by: -1) {
        //            print(strArray[i], terminator: "")
        //        }
        //        print("")
        
        
        // change to last char of every word to uppercase
        //        var greeting = "hello world, good day"
        //
        //        var strArray = Array(greeting)
        //
        //        for i in 0..<strArray.count {
        //            if strArray[i] == " " {
        //                if isValidCharacter(c: strArray[i-1]) {
        //                    strArray[i-1] = Character(String(strArray[i-1]).uppercased())
        //                } else {
        //                    strArray[i-2] = Character(String(strArray[i-2]).uppercased())
        //                }
        //            }
        //
        //            if strArray.count-1 == i {
        //                strArray[i] = Character(String(strArray[i]).uppercased())
        //            }
        //        }
        //        greeting = String(strArray)
        //
        //        print(greeting)
        //
        //    }
        //
        //    func isValidCharacter(c: Character) -> Bool {
        //        if c.isPunctuation || c.isCurrencySymbol || c.isMathSymbol ||
        //            c.isNumber || c.isSymbol || c.isWholeNumber {
        //            return false
        //        }
        //        return true
        //    }
        
        
        // reverse every word of string hello == olleh // NOTE whole string, only substrings
        
//        var greeting = "hello world, good day" // -> "olleh dlrow, doog yad"
//        
//        var strArray = Array(greeting)
//        
//        for i in 0..<strArray.count {
//            
//        }
//        reverseString()
//        reverseString2Pointers()
        
//        let string = "Abhishek"
//        let string2 = "Madam"
//        let count = findVowels(string: string)
//        print("Total Vowels Count: \(count)")
        
//        let indexes = findVowels2(string: string)
//        print(indexes)
//        print(isPalindrom(string2))
//        print(isPalindrom2(string))
        
//        let string = " "
//        let string2 = " "
        
//        print(validAnagram(string, string2))
        
        basics()
    }
    
    
    // MARK: lengthOfLongestSubstring
    
//    func lengthOfLongestSubstring(_ s: String) -> Int {
//        if s.isEmpty {
//            return 0
//        }
//        
//        if s.count == 1 {
//            return 1
//        }
//        
//        let strArray = Array(s)
//        
//        for i in 0..<strArray.count {
//            var map: [Int] = []
//            
//            for j in 0..<strArray.count {
//                
//                
//            }
//            
//        }
        
//        let strArray = Array(s)
//        var newString = ""
//        
//        for i in 0..<strArray.count {
//            let char = strArray[i]
//            if !newString.contains(char) && newString.last != char {
//                newString.append(strArray[i])
//            } else {
//                newString = ""
//                newString.append(strArray[i])
//            }
//        }
//        
//        return newString.count
//    }
    
    func reverseString() {
        
        let name = "Abhishek"
        let strArray = Array(name)
//        var reversed = "" // String
        var reversedCharArray: [Character] = []
        
        for i in stride(from: strArray.count - 1, through: 0, by: -1) {
//            reversed += String(strArray[i]) // This will create new String every time.
            reversedCharArray.append(strArray[i])
        }
                
        print(String(reversedCharArray))
//        print(reversed)
    }
    
   // Time - O(n)
   // Space - O(n)
    
    
    func reverseString2Pointers() {
        
        var name = "Abhishek"
        var array = Array(name)
        
        var left = array.startIndex
        var right = array.endIndex - 1
        
        while left < right {
            print("left: \(left), right: \(right)")
            
            array.swapAt(left, right)
            left += 1
            right -= 1
//            name.utf8CString.swapAt(left, right)
        }
        
        name = String(array)
        
        print(name)
    }
    
    //Find vowels in string and return count of it.
    
    func findVowels(string: String) -> Int {
        var count = 0
        let vowels: [Character] = ["A", "E", "I", "O", "U"]
        
        for ch in string {
            if vowels.contains(ch.uppercased()) {
                count += 1
            }
        }
        
        return count
    }
    
    //Find vowels in string and return Indexes of them.
    func findVowels2(string: String) -> [Int] {
        var index: [Int] = []
        let vowels: [Character] = ["A", "E", "I", "O", "U"]
        let strArray = Array(string)
        
        for i in 0..<strArray.count {
            if vowels.contains(strArray[i].uppercased()) {
                index.append(i)
            }
        }
        
        return index
    }
    
    //Build in method
    func isPalindrom(_ str: String) -> Bool {
        if str.lowercased() == String(str.lowercased().reversed()) {
            return true
        }
        return false
    }
    
    // 2 pointer approach
    func isPalindrom2(_ str: String) -> Bool {
        let strArray = Array(str.lowercased())
        var left = strArray.startIndex
        var right = strArray.endIndex - 1
        
        while left < right {
            if strArray[left] == strArray[right] {
                left += 1
                right -= 1
            } else {
                return false
            }
        }
        
        return true
    }
    
    
    // Defination - 2 words having same number and same characters, the sequence can be different
    func validAnagram(_ str1: String, _ str2: String) -> Bool {
        if str1.isEmpty || str2.isEmpty {
            return false
        }
        
        if str1.count != str2.count { //length should also be same
            return false
        }
        
        var map: [Character:Int] = [:] // frequency count
        
        for ch in str1.lowercased() {
            map[ch, default: 0] += 1
        }
        
        for ch in str2.lowercased() {
            //map.contains - it search in whole array so it takes O(n) it will increase the time complexity.
//            if !map.contains(where: { $0.key == j }) {
//                return false
//            } else {
//                map[j, default: 0] -= 1
//            }
            
            if let count = map[ch] {
                map[ch] = count - 1
                
                if map[ch] == 0 {
                    map.removeValue(forKey: ch)
                }
            } else {
                return false
            }
        }
        
        return map.isEmpty
    }
    
    func basics() {
        let s = "Hello world"
        
        
        
        
    }
        
}
