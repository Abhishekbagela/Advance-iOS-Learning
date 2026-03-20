//
//  findVovelsFromString.swift
//  DSA
//
//  Created by Abhishek Bagela on 17/02/26.
//

import Foundation

func findVowelCountFromString(_ string: String) -> Int {
    let vowels: [String] = ["A","E","I","O","U"]
    var foundVowels: [Character] = []
    
    for s in string.lowercased() {
        if vowels.contains(where: { $0.lowercased() == "\(s)" }) {
            foundVowels.append(s)
        }
    }
    
    return foundVowels.count
}

func vowelsCountInCharArray(_ array: [Character]) -> Int {
    let vowels: [Character] = ["A","E","I","O","U"]
    var foundVowels: [Character] = []
    
    array.forEach { char in
        if vowels.contains(where: {$0.lowercased() == char.lowercased()}) {
            foundVowels.append(char)
        }
    }
    
    return foundVowels.count
}

func findVowelCountWithElement(_ string: String) -> [Character:Int]{
    let vowels: [Character] = ["A","E","I","O","U"]
    var foundVowels: [Character:Int] = [:]
    
    string.forEach { char in
        if vowels.contains(where: { $0.lowercased() == char.lowercased() }) {
            foundVowels[char, default: 0] += 1
        }
    }
    
    return foundVowels
}

// string - "fsjhfshfskfh"
// find how many times this characters appears = s,f,e,r,h,q,c

func findDuplicateFromStringUsingHashing(_ string: String, charArray: [Character]) -> [Character: Int] {
    var hash: [UInt8:Int] = [:]
    var valueCount: [Character: Int] = [:]
    
    //unicodeScalars will return ascii values of each character
    for ascii in string.unicodeScalars {
        //ascii.value return
        hash[UInt8(ascii.value), default: 0] += 1
    }
    
    for i in 0..<charArray.count {
        let char = charArray[i]
        if let charAsciiValue = char.asciiValue, let element = hash[charAsciiValue] {
            valueCount[char] = element
        }
    }
    
    return valueCount
}
