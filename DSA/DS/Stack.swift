//
//  Stack.swift
//  DSA
//
//  Created by Abhishek Bagela on 09/03/26.
//

import Foundation

public struct Stack<T> {
    
    private var array: [T]?
    
    init(_ array: [T]? = []) {
        self.array = array
    }

    public var allElements: [T]? {
        array
    }
    
    public var isEmpty: Bool {
        array?.isEmpty ?? true
    }
    
    public mutating func push(_ element: T) {
        array?.append(element)
    }
    
    @discardableResult // it disable the warning if return element was not taken care of
    public mutating func pop() -> T? {
        array?.popLast()
    }
    
    public func peek() -> T? {
        array?.first
    }
}
