//
//  MergeShort.swift
//  DSA
//
//  Created by Abhishek Bagela on 29/03/26.
//

import Foundation

extension Shorting {
    
    // Array: [2,5,1,4,8,9,2,3,5]
    //[2,5,1,4,8] [9,2,3,5]
    //[2,5,1] [4,8] [9,2] [3,5]
    //[2,5] [1] [4] [8] [9] [2] [3] [5]
    //[2] [5] [1] [4] [8] [9] [2] [3] [5]
    
    
    func mergeShort(array: inout [Int], start: Int, end: Int) {
         // start, mid, end all are indexes
        
        if array.isEmpty ||
           array.count == 1 ||
           start == end     // if left and right pointer on same index
        { return }
        
        let mid = (start + end) / 2
        
        //Step 1: Divide the array into 2 parts till its only have single elements
        mergeShort(array: &array, start: start, end: mid) // left part
        mergeShort(array: &array, start: mid+1, end: end) // right part
        merge(array: &array, start: start, mid: mid, end: end) // merge both part
        
    }
    
    func merge(array: inout [Int], start: Int, mid: Int, end: Int) {
        
        var result: [Int] = []
        
        //2. Create 2 pointers
        var left = start
        var right = mid + 1
        
        //3: Compare elements of both the part and add to new array based on position
        while (left <= mid && right <= end) {
            if array[left] < array[right] {
                result.append(array[left])
                left += 1
            } else {
                result.append(array[right])
                right += 1
            }
        }
        
        //4.1 to add the left part of array if right part have no more elements
        while (left <= mid) {
            result.append(array[left])
            left += 1
        }
        
        //4.2 to add the right part of array if left part have no more elements
        while (right <= end) {
            result.append(array[right])
            right += 1
        }
        
        //5. merge the sorted part to original array
        for i in start...end {
            array[i] = result[i-start]
        }
    }
    
}



extension Shorting {
    // Check base condition if start should be less or equal to the last element
    // Divider array into to part until each part have single element
    // Make 2 pointers to compare both parts of the elements
    // Compare both parts of the elements and add the small one to new array
    // Check if left or right part run out of the elements then add the remaining part array to new array
    // Merge new array to main array
    
    func mergeShort1(array: inout [Int], start: Int, end: Int) {
        
        if array.isEmpty ||
            array.count <= 1 ||
            start == end
        {
            return
        }
        
        let mid = (start + end) / 2
        
        mergeShort1(array: &array, start: start, end: mid)
        mergeShort1(array: &array, start: mid+1, end: end)
        merge1(array: &array, start: start, mid: mid, end: end)
    }
    
    func merge1(array: inout [Int], start: Int, mid: Int, end: Int) {
        
        var left = start
        var right = mid + 1
        var new: [Int] = []
        
        while(left <= mid && right <= end) {
            if array[left] <= array[right] {
                new.append(array[left])
                left += 1
            } else {
                new.append(array[right])
                right += 1
            }
        }
        
        while (left <= mid) {
            new.append(array[left])
            left += 1
        }
        
        while (right <= end) {
            new.append(array[right])
            right += 1
        }
        
        for i in start...end {
            print("i: \(i)")
            print("start: \(start)")
            print("new: \(new[i-start])")
            array[i] = new[i-start]
        }
        
    }
    
}






























