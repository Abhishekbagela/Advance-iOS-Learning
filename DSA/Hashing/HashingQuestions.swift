//
//  HashingQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

class HashingQuestions {
    
    //BRUTE FORCE
    static func findTheHighestFrequencyOfElements(_ array: [Int]) -> Int {
        if array.isEmpty { return 0 }
        
        var map: [Int:Int] = [:]
        
        for i in 0..<array.count {
            map[array[i], default: 0] += 1
        }
                
        var frequency = 0
        for (_,v) in map.enumerated() {
            if frequency < v.value {
                frequency = v.value
            }
        }
        return frequency
    }
    
}
