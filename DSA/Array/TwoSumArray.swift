//
//  TwoSumArray.swift
//  DSA
//
//  Created by Abhishek Bagela on 10/01/26.
//

import Foundation

//The 2 pointer algo works in sorted array only. if it is unsorted then we have to use the other techniques like sliding window.

//func twoSumOfSortedArray(_ array: [Int], _ target: Int) -> [Int] {
//    print("ccxcc twoSumOfSortedArray")
//    if array.count < 1 {
//        return array
//    }
//    
//    var left = 1
//    var right = array.count
//    
//    while left < right {
//        
//        let sum = array[left-1] + array[right-1]
//        
//        if sum == target {
//            return [left, right]
//        } else if sum < target {
//            left += 1
//        } else {
//            right -= 1
//        }
//    }
//    
//    return [-1, -1]
//}
//
//func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
//    var left = 0
//    var right = nums.count-1
//    
//    while left < right {
//        print("sum: \(nums[left] + nums[right])")
//        
//        if nums[left] + nums[right] == target {
//            return [left, right]
//            
//        } else if target < nums[right] {
//            print("right -= 1")
//            right -= 1
//        } else {
//            print("left += 1")
//            left += 1
//        }
//    }
//    
//    return []
//}
//
//// Approach: Sorting + 2 pointer -
///*
//    Time Complexity: O (n log n)
//    
//    HashMap uses extra memory
//    Two pointer uses less memory but requires sorting
// */
//
//func twoSum2(_ nums: [Int], _ target: Int) -> [Int] {
//    // Step 1: Pair numbers with their original indices.
//    let numbers = nums.enumerated().sorted(by: { $0.element > $1.element })
//    
//    var left = 0
//    var right = numbers.count - 1
//    
//    // Step 2: Use two pointers, one at the start and another at the end.
//    while left < right {
//        let sum = numbers[left].element + numbers[right].element
//        
//        // Step 3: If the numbers at the two pointers add up to the target, return their original indices.
//        if sum == target {
//            return [numbers[right].offset, numbers[left].offset]
//        } else if sum < target {
//            left += 1
//        } else {
//            right -= 1
//        }
//    }
//    
//    // Step 4: If no suitable pair is found, return an empty array.
//    return []
//}
//
//// Approach: HashMap(Dict) -
//
//func twoSum3(_ nums: [Int], target: Int) -> [Int] {
//    var map: [Int:Int] = [:] // [num:index]
//
//    for (index, value) in nums.enumerated() {
//        let compound = target - value // -1,-2,-3,-4,-5
//        print("compound \(compound)")
//        
//        if let foundIndex = map[compound] {
//            print("foundIndex \(foundIndex), index \(index)")
//            return [foundIndex, index]
//        }
//        print("map[value] \(value), index \(index)")
//        map[value] = index // -1,0 -2,1 -3,
//    }
//    
//    return []
//}
//
//// 1 will create s dic
//// 2 will iterate array index and element (using enumarated())
//// 3 will subtract the value from target and check that remaining number found in dic
//// 4 if find them will return that foundIndex and current index
//// 5 else will add that index on value in dict
//
//
//
//
//func sumOfTwo(array: [Int], target: Int) -> [Int] {
//    
//    var map: [Int:Int] = [:]
//    
//    for (index, value) in array.enumerated() {
//        let remaining = target - value
//        if let indexFound = map[remaining] {
//            return [indexFound, index]
//        }
//        map[value] = index
//    }
//    return []
//}
//
//


extension ArrayQuestions {
    
    convenience init(_ id: String) {
        self.init()
        let test1: [Int] = [2,7,11,15,0] // 9
        let test2: [Int] = [3,2,4] // 6
        let test3: [Int] = [3,3] // 6
 
        let target = 9
        
//        let output = twoSumBruteForce(test3, target)
//        print("twoSumBruteForce output: \(output)")
//        let output = optimisedSol1(test3, target)
//        print("optimisedSol1 output: \(output)")
        
        let output = threeSumBruteForce(test1, target)
        print("threeSumBruteForce output: \(output)")
    }
    
    //time - O(n2)
    //space - O(1)
    func twoSumBruteForce(_ array: [Int], _ target: Int) -> [Int] {
        if array.isEmpty || array.count < 2 {
            return array
        }
        
        for i in 0..<array.count {
            for j in i+1..<array.count {
                if array[i] + array[j] == target {
                    return [i,j]
                }
            }
        }
        
        return [-1,-1]
    }
    
    
    // Dictionary (HashMap)
    // time - O(n)
    // space - O(n)
    func optimisedSol1(_ array: [Int], _ target: Int) -> [Int] {
        if array.isEmpty || array.count < 2 {
            return array
        }
        
        var map: [Int:Int] = [:] //value:index
        
        for (index, value) in array.enumerated() {
            let difference = target - value
            
            if let foundIndex = map[difference] {
                return [foundIndex, index]
            }
            
            map[value] = index
        }
        
        return [-1,-1]
    }
    
    // Time: O(n3)
    // Space: O(1)
    func threeSumBruteForce(_ array: [Int], _ target: Int) -> [Int] {
        if array.isEmpty || array.count < 3 {
            return array
        }
        
        for i in 0..<array.count {
            for j in i+1..<array.count {
                for k in j+1..<array.count {
                    if array[i] + array[j] + array[k] == target {
                        return [i,j,k]
                    }
                }
            }
        }
        
        return []
    }
    
    func threeSumOpt1(_ array: [Int], _ target: Int) -> [Int] {
        if array.isEmpty || array.count < 3 {
            return array
        }
        
        var map: [Int:Int] = [:]
        
        for i in 0..<array.count {
            let difference = target - array[i]
            if let indexFound = map[difference] {
                return [indexFound, i]
            } else {
                map[array[i]] = i
            }
        }
        return []
    }
    
    
    
}

















func reverseString(_ string: String) {
    if string.isEmpty {
        return
    }
    
    let array = Array(string)
    var reverseArray: [Character] = []
    
    for i in stride(from: array.count-1, through: 0, by: -1) {
        reverseArray.append(array[i])
    }
    
    print(String(reverseArray))
}

func twoSum11(_ array: [Int], target: Int) -> [Int] {
    
    if array.isEmpty || array.count < 2 {
        return [-1,-1]
    }
    
    var map: [Int:Int] = [:]
    
    for i in 0..<array.count {
        
        let reminder = target - array[i]
        
        if let index = map[reminder] {
            return [index, i]
        } else {
            map[array[i]] = i
        }
    }
    
    return [-1,-1]
}
