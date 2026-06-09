//
//  AddTwoNumbers.swift
//  DSA
//
//  Created by Abhishek Bagela on 09/06/26.
//

import Foundation

/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init() { self.val = 0; self.next = nil; }
 *     public init(_ val: Int) { self.val = val; self.next = nil; }
 *     public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
 * }
 *
 *  Input: l1 = [2,4,3], l2 = [5,6,4]
 *  Output: [7,0,8]
 *  Explanation: 342 + 465 = 807.
 *
 */
public class ListNode {
    public var val: Int
    public var next: ListNode?
    public init() { self.val = 0; self.next = nil; }
    public init(_ val: Int) { self.val = val; self.next = nil; }
    public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
}



class Solution {
    init() {
        var l1: ListNode {
            let node = ListNode(2)
            node.next = ListNode(4)
            node.next?.next = ListNode(9)
            return node
        }
        
        var l2: ListNode {
            let node = ListNode(5)
            node.next = ListNode(6)
            node.next?.next = ListNode(4)
            node.next?.next?.next = ListNode(9)
            return node
        }
        
        let o = addTwoNumbers(l1, l2)
    
        var current = o
        while let next = current?.next {
            print("addTwoNumbers output:", current?.val)
            current = next
        }
        print("addTwoNumbers output:", current?.val)
        
//        let v1 = o?.val
//        let v2 = o?.next?.val
//        let v3 = o?.next?.next?.val
//        let v4 = o?.next?.next?.val
        
//        print("addTwoNumbers output:", v1,v2,v3)
    }
    
    //MARK: Brute force approach - leetcode
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        
        if l1 == nil && l2 == nil {
            return nil
        }
        
        var sum1 = 0
        var sum2 = 0
        
        if l1 != nil {
            var next = l1
            while(next != nil) {
                let val = next?.val
                sum1 = (sum1 * 10) + (val ?? 0)
                
                print("--- l1 ---")
                print("val:", val)
                print("sum2:", sum1)
                next = next?.next
            }
        }
        
        if l2 != nil {
            var next = l2
            while(next != nil) {
                let val = next?.val
                sum2 = (sum2 * 10) + (val ?? 0)
                
                print("--- l2 ---")
                print("val:", val)
                print("sum2:", sum2)
                
                next = next?.next
            }
        }
        
        var finalSum = sum2 + sum1
        print("finalSum:", finalSum)
        
        var newListNode: ListNode? = nil
        
        while finalSum > 0 {
            let lastDigit = finalSum % 10
            
            if newListNode == nil {
                newListNode = ListNode(lastDigit)
            } else {
                var current = newListNode
                while let next = current?.next {
                    current = next
                }
                current?.next = ListNode(lastDigit)
            }
            
            finalSum = finalSum / 10
        }
        
        return newListNode
    }
}
