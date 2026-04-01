//
//  FindMissingNumber.swift
//  DSA
//
//  Created by Abhishek Bagela on 29/03/26.
//

import Foundation

extension ArrayQuestions {
    func findMissingNumber(array: [Int], sizeOfArray: Int) -> Int {
        var total = 0
        for i in 1...sizeOfArray { // element edition from 0 to till size
            total += i
        }
        
        var arrayElementTotal = 0
        for j in 0..<array.count {
            arrayElementTotal += array[j]
        }
        
        return total - arrayElementTotal
    }
    
    func findMissingElements(_ nums: [Int]) -> [Int] {
        
        if nums.isEmpty { return nums }
        if nums.count == 1 { return nums }
        
        let sortedNums = nums.sorted()
        
//        print("sortedNums \(sortedNums)")
        
        let first = sortedNums.first ?? 0
        let last = sortedNums.last ?? 0
        
//        print(<#T##items: Any...##Any#>)
        
        var newArray: [Int] = []
        
        for i in first...last {
            print("i: \(i)")
            if !sortedNums.contains(i) {
                newArray.append(i)
            }
//            if sortedNums.contains(where: { $0 != i }) {
//                newArray.append(i)
//            }
            
            // if sortedNums.contains(where: { $0 != i }) {
//            if sortedNums.contains(where: { $0 == i}) {
//                continue
//            } else {
//                newArray.append(i)
//            }
        }
        
        return newArray
    }
    
}
