//
//  HashingQuestions.swift
//  DSA
//
//  Created by Abhishek Bagela on 18/03/26.
//

import Foundation

class HashingQuestions {
    
    init() {
        let array = [1,3,5,7,9,2,4,56,4,2,13,4,5,6,4,2,2,2,2,2]
        let o = findTheHighestFrequencyOfElements2(array)
        print(o)
    }
    
    //BRUTE FORCE
    func findTheHighestFrequencyOfElements(_ array: [Int]) -> Int {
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
    
    func findTheHighestFrequencyOfElements2(_ array: [Int]) -> Int {
        
        if array.isEmpty {
            return 0
        }
        
        // pre-storing
        var map: [Int:Int] = [:]
        
        for (_,e) in array.enumerated() {
            map[e, default: 0] += 1
        }
        
        // fetching
        var highestFreq = 0
        
        for v in map.values {
            if highestFreq < v {
                highestFreq = v
            }
        }
        
        return highestFreq
    }
}
