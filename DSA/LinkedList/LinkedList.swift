//
//  LinkedList.swift
//  DSA
//
//  Created by Abhishek Bagela on 17/05/26.
//

import Foundation


//class Machine {
//    let name: String
//    let model: Int
//    
//    init(name: String, model: Int) {
//        self.name = name
//        self.model = model
//    }
//}
//
//var machines = [
//    Machine(name: "Wending", model: 121),
//    Machine(name: "Washing", model: 122),
//    Machine(name: "Mixing", model: 123)
//]
//
//
//struct NewNode<T> {
//    var data: T
//    var next: NewNode?
//    
//    init(data: T, next: NewNode? = nil) {
//        self.data = data
//        self.next = next
//    }
//}

final class Node<T> {
    var data: T
    var next: Node?
    
    init(data: T) {
        self.data = data
    }
    
    init(data: T, next: Node?) {
        self.data = data
        self.next = next
    }
}

// associatedtype Protocol - it is used to make any Protocol to support Generic types.
// associatedtype Enum - It is a parameter of enum cases.
// Difference between associatedtype and RawValue in enum -

protocol LinkedListProtocol {
    associatedtype T
    
    var head: Node<T>? { get set }
    mutating func addElementToFirst(_ data: T)
    mutating func addElementToLast(_ data: T)
    mutating func removeFirstElement() -> T?
    mutating func removeLastElement() -> T?
    //    func reverse() -> LinkedList
    
}

extension LinkedListProtocol {
    func printLinkedList() {
        var next: Node? = head
        
        while next != nil {
            print(next?.data ?? "", separator: "\n")
            next = next?.next
        }
    }
}

struct SinglyLinkedList<T>: LinkedListProtocol {
    
    internal var head: Node<T>?
    
    mutating func addElementToFirst(_ data: T) {
        let headCopy = head
        head = Node(data: data)
        head?.next = headCopy
    }
    
    mutating func addElementToLast(_ data: T) {
        let newNode = Node(data: data)
        
        // If it is first element then it will become the first node
        if head == nil {
            head = newNode
            return
        }
        // keep the ref. of head to access the last element of list
        var current = head
        
        // iterate to the end of list
        while current?.next != nil {
            // found last element if the node does't have the next node ref.
            current = current?.next
        }
        
        // now add the newNode to end
        current?.next = newNode
    }
    
    @discardableResult
    mutating func removeFirstElement() -> T? {
        guard let head = head else { return nil }
        let headCopy = head
        self.head = head.next
        return headCopy.data
    }
    
    @discardableResult // Note - it discard the result type them means not show warning a calling time to store the returned value
    mutating func removeLastElement() -> T? {
        //If list is empty
        if head == nil {
            return nil
        }
        
        //If list has only one element
        if head?.next == nil {
            head = nil
        }
        
        var lastElementCopy = head?.next
        while head?.next == nil {
            lastElementCopy = head?.next
            head?.next = nil
        }
        
        return lastElementCopy?.data
    }
    
    
}

class LLNode<T> {
    var value: T
    var previous: LLNode?
    var next: LLNode?
    
    init(value: T) {
        self.value = value
    }
}

// Doubly linked list
class DoublyLinkedList<T> {
    public typealias Node = LLNode<T>
    var head: Node?
    
    public var first: Node? {
        return head
    }
    
    public var last: Node? {
        guard var node = head else { return nil }
        while let next = node.next {
            node = next
        }
        return node
    }
    
    public var count: Int {
        guard var node = head else { return 0 }
        var count = 1
        
        while let next = node.next {
            node = next
            count += 1
        }
        
        return count
    }
    
    public var print: String {
        var strArray = "["
        guard var node = head else {
            return strArray + "]"
        }
        
        while let next = node.next {
            strArray += "\(node.value), "
            node = next
        }
        strArray += "\(node.value)"
        return strArray + "]"
    }
    
    public func append(_ value: T) {
        let newNode = Node(value: value)
        if let lastNode = last {
            newNode.previous = lastNode
            lastNode.next = newNode
        } else {
            head = newNode
        }
    }
    
    public func node(atIndex index: Int) -> Node {
        if index == 0 {
            return head!
        } else {
            var node = head?.next
            for _ in 1 ..< index { // ..< - half range
                node = node?.next
                if node == nil {
                    break
                }
            }
            return node!
        }
    }
    
    public func insert(value: T, atIndex index: Int) {
        let newNode = Node(value: value)
        
        if index == 0 {
            // point the current head as newNode next
            newNode.next = head
            // because the current head's prev is nil so point it to newNode
            head?.previous = newNode
            // then newNode will become head
            head = newNode
        } else {
            
            // get prev & next node from index
            let prev = self.node(atIndex: index - 1)
            let next = prev.next
            
            prev.next = newNode
            next?.previous = newNode
        }
    }
    
    public func remove(node: Node) -> T {
        //get prev and next
        let prev = node.previous
        let next = node.next
        
        // Check if the node is in the middle then link the previews and next element together.
        if let prev = prev {
            prev.next = next
        } else {
            // If it is first element the make next to head.
            head = next
        }
        
        // then link the previous to next previous
        next?.previous = prev
        
        // Here remove the connection of deleted node
        node.previous = nil
        node.next = nil
        
        return node.value
    }
        
    public func removeAt(_ index: Int) -> T {
        let nodeToRemove = node(atIndex: index)
        return remove(node: nodeToRemove)
    }
}
