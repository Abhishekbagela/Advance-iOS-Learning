//
//  Find the Index of the First Occurrence in a String.swift
//  DSA
//
//  Created by Abhishek Bagela on 12/06/26.
//

import Foundation

class SolutionEx {
    
    init() {
        let haystack = "a"
        let needle = "a"
        print("Index:", strStr(haystack, needle))
    }
    
    func strStr(_ haystack: String, _ needle: String) -> Int {
        var left = 0
        var right = needle.count - 1
        
        let strArray = Array(haystack)
        
        while(left <= right && right < strArray.count) {
            if String(strArray[left...right]) == needle {
                return left
            }
            
            left += 1
            right += 1
            
        }
        
        return -1
    }
    
}
