//
//  ArrayProblem20.swift
//  DSA
//
//  Created by Abhishek Bagela on 14/04/26.
//

import Foundation

/**
1. Find maximum element in array
2. Find minimum element
3. Find second largest element
4. Reverse an array
5. Check if array is sorted
6. Remove duplicates from sorted array
7. Move all zeros to end
8. Find sum of all elements
9. Find average of array
10. Search element (linear search)
11. Count occurrences of an element
12. Find missing number (1 to n)
13. Merge two arrays
14. Find intersection of two arrays
15. Find union of two arrays
16. Rotate array by 1 position
17. Rotate array by k positions
18. Find largest and smallest together
19. Check if array contains duplicates
20. Find index of first occurrence
 */

class ArrayProblem20 {
    
    init() {
//        problem1()
//        problem2()
//        problem3()
        
//        twoSum()
//        containsDuplicate()
//        checkIfStringsAreRotationsOfEachOther()
//        checkIfStringsAreRotationsOfEachOther2()
        newProb()
    }
    
    // 1. Find maximum element in array
    func problem1() {
        
        let array = [1,2,3,6,3,8,3,6]
        var max = 0
        for i in 0..<array.count {
            if max < array[i] {
                max = array[i]
            }
        }
        
        //        print("Maximum element: \(max)")
    }
    
    // 2. Find minimum element
    func problem2() {
        let array = [1,2,3,6,3,8,3,6]
        
        if array.isEmpty {
            return
        }
        
        var min = array.first ?? 0
        for i in 0..<array.count {
            if min > array[i] {
                min = array[i]
            }
        }
        
//        print("Minimum element: \(max)")
    }
    
    // 3. Find second largest element
    func problem3() {
        let array = [1,2,3,6,3,8,3,6]
        
        if array.isEmpty {
            return
        }
        
        //1 solution - sort the array and pick second last
        
        let sortedArray = array.sorted()
        let secondLastElement = sortedArray[sortedArray.count - 2]
        print("Second Last Element: \(secondLastElement)")
    }
    
    func twoSum() {
        let array = [2,5,6,3,2,9,4]
        let target = 5
        
        if array.isEmpty { return }
        if array.count < 2 { return }
        
        var map: [Int:Int] = [:]
        
        for i in 0..<array.count {
            let remain = target - array[i]
            
            if let foundIndex = map[remain] {
                print("Output:", array[i], array[foundIndex], "are those number which addition is", target)
                break
            }
            
            map[array[i]] = i
        }
        
        // there are two ways to do this
        // 1: if array is shorted then use two pointer also
        // 2: else use hashMap
        
        // 2:
//        var map: [Int:Int] = [:]
//        let sortArr = array.sorted()
//        var left = 0
//        var right = sortArr.count-1
//        
//        while left < right {
//            if sortArr[left] + sortArr[right] == target {
//                print("Output: ", sortArr[left], sortArr[right], " are those number which addition is ", target)
//                break
//            }
//            
//            left += 1
//            right -= 1
//        }
        
        print("twoSum end")
    }
    
    func findDuplicates() -> [Int] {

        let array = [2,5,6,3,2,9,4,3]
        
        var map: [Int:Int] = [:]
        var duplicates: [Int] = []
        
        for i in 0..<array.count {
            if map.contains(where: { $0.key == array[i] }) {
                if duplicates.contains(where: { $0 != array[i] }) {
                    duplicates.append(array[i])
                }
            } else {
                map[array[i]] = 1
            }
        }
        
        return duplicates
    }
    
    func containsDuplicate() -> Bool {
        
        let array = [2,5,6,3,2,9,4,3]
        
        var map: [Int:Int] = [:]
//        var duplicate: Array<Int> = []
        
        for i in 0..<array.count {
            if map.contains(where: { $0.key == array[i] }) {
//                map[array[i], default: 0] += 1
                return true
            } else {
                map[array[i]] = 1
            }
//            if let freq = map[array[i]], freq == 2 {
//                duplicate.append(array[i]) // if asked to find all the duplicate
//            }
        }
        return false
//        if duplicate.isEmpty {
//            print("No Duplicate")
//        } else {
//            print("Duplicate elements", duplicate)
//        }
    }
    
    // Time - O(n2)
    // Space - O(n)
    func checkIfStringsAreRotationsOfEachOther() {
        let str1 = "abcd"
        let str2 = "acbd"
        
        var strArray1 = Array(str1)
        let strArray2 = Array(str2)
        
        var count = 0
        
        while count < strArray1.count { // O(n) - Run till end n times
            if strArray1 == strArray2 { // O(n) - Check every element till n
                print("TRUE")
                return
            }
            
            let temp = strArray1[0]
            strArray1.remove(at: 0) // O(n) - it will shift all elements after delete
            strArray1.append(temp)
            count += 1
        }
        
        print("FALSE")
        
//        for _ in 0..<strArray1.count {
//            print(strArray1)
//            
//            if strArray1 == strArray2 {
//                print("TRUE")
//                return
//            }
//            
//            let temp = strArray1[0]
//            strArray1.append(temp)
//            strArray1.remove(at: 0)
//        }
//
//        print("FALSE")
    }
    
    
    func checkIfStringsAreRotationsOfEachOther2() -> Bool {
        let str1 = "abcd" //abcdabcd - cdab
        let str2 = "acbd"
        
        guard str1.count != str2.count else { return false }
        
        let str = str1 + str1
        if str.contains(str2) {
            print("TRUE")
            return true
            
        } else {
            print("FALSE")
            return false
        }
    }
    
    func problem6() {
        
    }
    
    func problem7() {
        
    }
    
    func problem8() {
        
    }
    
    func problem9() {
        
    }
    
    func problem10() {
        
    }
    
    func problem11() {
        
    }
    
    func problem12() {
        
    }
    
    func problem13() {
        
    }
    
    func problem14() {
        
    }
    
    func problem15() {
        
    }
    
    func problem16() {
        
    }
    
    func problem17() {
        
    }
    
    func problem18() {
        
    }
    
    func problem19() {
        
    }
    
    func problem20() {
        
    }
    
    func newProb() {
        
//        let array = ""
        
        
    }
}
