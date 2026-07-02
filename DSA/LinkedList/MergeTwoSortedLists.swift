//
//  MergeTwoSortedLists.swift
//  DSA
//
//  Created by Abhishek Bagela on 01/07/26.
//

import Foundation

// Definition for singly-linked list.
public class LNode {
    public var val: Int
    public var next: LNode?
    public init() { self.val = 0; self.next = nil; }
    public init(_ val: Int) { self.val = val; self.next = nil; }
    public init(_ val: Int, _ next: LNode?) { self.val = val; self.next = next; }
}
 
class MergeTwoSortedLists {
    
    init() {
        let list1 = [1,2,4]
        let list2 = [1,3,4]
        
//        mergeTwoLists()
    }
    
    func mergeTwoLists(_ list1: LNode?, _ list2: LNode?) -> LNode? {
        
        var list: LNode? = nil
        
        var node = list1
        while node?.next == nil {
            list?.next = node?.next
        }
        
        var node2 = list2
        while node2?.next == nil {
            list?.next = node2?.next
        }
        
        while list?.next == nil {
            print(list?.val)
        }
        
        return list
    }
    
}


func giveFibonacci(till to: Int) -> [Int] {
    
    var sequence = [0,1]

    for i in 2...to {
        let count = sequence.count
        let sum = sequence[count-1] + sequence[count-2]
        sequence.append(sum)
    }
    
    return sequence
    
}
