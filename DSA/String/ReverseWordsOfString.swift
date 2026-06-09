//
//  ReverseWordsOfString.swift
//  DSA
//
//  Created by Abhishek Bagela on 01/06/26.
//

import Foundation

struct ReverseWordsOfString {
    
    init() {
        let s = "Hello World!"
        let o = reverse(s)
        print("Reverse: \(o)")
    }
    
    func reverse(_ string: String) -> String {
        var chars = Array(string)
        
        var start = 0
        
        for i in 0...chars.count {
            
            let spaceFound = chars[i] == " "
            let atLastPosition = i == chars.count
            
            if spaceFound || atLastPosition {
                
                var left = start // after space
                var right = i - 1 // before space
                
                while left < right {
                    chars.swapAt(left, right)
                    left += 1
                    right -= 1
                }
                
                start = i + 1 // Space + 1
            }
        }
        
        return String(chars)
    }
    
    
    
}
