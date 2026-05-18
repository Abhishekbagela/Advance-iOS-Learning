//
//  LinkedList.swift
//  DSA
//
//  Created by Abhishek Bagela on 17/05/26.
//

import Foundation

final class Node<T> {
    var data: T
    var node: Node?
    
    init(data: T, node: Node? = nil) {
        self.data = data
        self.node = node
    }
}

final class LinkedList<T> {
    
    var head: Node<T>
    var next: Node<T>?
    
    init(head: Node<T>, next: Node<T>? = nil) {
        self.head = head
        self.next = next
    }
    
    func printLinkedList() {
        let copy = self
        var next: Node? = copy.head
        
        while next != nil {
            print(next?.data ?? "")
            next = next?.node
        }
    }

    func addNode(_ new: Node<T>) {
        next = new
    }
    
    func removeLastNode() {
        next = nil
    }
    
    func removeFirstNode() {
        if let next = next {
            head = next
        }
    }
}
