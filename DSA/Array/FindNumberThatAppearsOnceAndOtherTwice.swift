//
//  FindNumberThatAppearsOnceAndOtherTwice.swift
//  DSA
//
//  Created by Abhishek Bagela on 28/05/26.
//

import Foundation

struct FindNumberThatAppearsOnceAndOtherTwice {
    
    init() {
//        let o = findNumberThatAppearsOnceAndOtherTwice()
//        let o = findNumberThatAppearsOnceAndOtherTwice_using_dic()
        let o = findAllNumberThatAppearsOnceAndOtherTwice_using_dic()
        print("Number that appears once: \(o)")
    }
        
    // Brute force
    // Time Complexity - O(n2)
    // Space Complexity - O(1)
    func findNumberThatAppearsOnceAndOtherTwice() -> Int {
        
        let array = [1,1,2,3,3,4,4,5,5]
        
        for i in 0..<array.count {
            let num = array[i]
            var count = 0
            
            for j in 0..<array.count {
                if array[j] == num {
                    count += 1
                }
            }
            
            if count == 1 {
                return num
            }
        }
        
        return 0
    }
    
    func findNumberThatAppearsOnceAndOtherTwice_using_dic() -> Int {
        
//        let array = [1,1,2,3,3,4,4,5,5]
        let array = [334,545,77,3235,67,54454,7686,745,34,3454,5464343574,434364,3,43,546,5,35,35]
        var map: [Int:Int] = [:]
        
        for i in 0..<array.count {
            map[array[i], default: 0] += 1
        }
        
        for dic in map {
            if dic.value == 1 {
                return dic.key
            }
        }
        
        return 0
    }
    
    func findAllNumberThatAppearsOnceAndOtherTwice_using_dic() -> [Int] {
        
        let array = [334,545,77,3235,67,54454,7686,745,34,3454,5464343574,434364,3,43,546,5,35,35]
        var map: [Int:Int] = [:]
        
        for i in 0..<array.count {
            map[array[i], default: 0] += 1
        }
        
        var elements: [Int] = []
        for dic in map {
            if dic.value == 1 {
                elements.append(dic.key)
            }
        }
        
        return elements
    }
}
