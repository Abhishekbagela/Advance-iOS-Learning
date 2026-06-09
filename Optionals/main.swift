//
//  main.swift
//  Optionals
//
//  Created by Abhishek Bagela on 02/03/26.
//

import Foundation

//enum MyOptional<Wrapper>: ExpressibleByNilLiteral {
//    
//    case null
//    case optional(Wrapper)
//    
//    init(nilLiteral: ()) {
//        self = .null
//    }
//}
//
//var name: MyOptional<Int> = nil
////name = .optional(0)
//
//print(name)

@frozen public enum Optional<T: Equatable>: ExpressibleByNilLiteral {
    case none
    case value(T)
    
    public init(nilLiteral: ()) {
        self = .none
    }
    
    public init(value: T) {
        self = .value(value)
    }
    
    static func ??(lhs: Optional, rhs: @autoclosure ()->T) -> T {
        if case .value(let t) = lhs {
            return t
        }
        return rhs()
    }
    
    public var isSome: Bool {
        if case .value = self { return true }
        return false
    }
    
    public var isNone: Bool {
        if case .none = self { return true }
        return false
    }
    
    public func ifLet(_ completion: (T) -> Void) {
        if case .value(let t) = self {
            completion(t)
        }
    }
    
    public func guardLet(_ completion: () -> Void) -> T? {
        if case .value(let value) = self {
            return value
        } else {
            completion()
            return nil
        }
    }
}


//var name: Optional<String> = nil
//name = .value("Abhishek")
//name = nil
//print(name)

// Unwrap by 4 ways -
/**
 1: Force
 2: if let
 3: guard let
 4: optional chaining //for objects method and props
 5: Nil-coalescing
 */
//print(name!)
//print(name ?? "default")


//switch name {
//case .none:
//    print("nil")
//case .value(let name):
//    print("name: \(name)")
//}

//name.ifLet { name in
//    print("ifLet \(name)")
//}
//
//let value = name.guardLet {
//    return
//}
//
//print(value ?? "")





public enum CustomOptional<T: Equatable>: ExpressibleByNilLiteral {
    case value(T)
    case none
    
    public init(nilLiteral: ()) {
        self = .none
    }
    
//    public init(_ value: Self) {
//        self = value
//    }
    
    public init(_ value: T) {
        self = .value(value)
    }
    
    public func ifLet(completion: (T) -> Void) {
        if case .value(let t) = self {
            completion(t)
        }
    }
    
    public func guardLet(completion: (T) -> Void) {
        guard case let .value(t) = self else { return }
        completion(t)
    }
}


let school: CustomOptional<String> = .value("Ideal")
print(school)

let nilValue: CustomOptional<String> = nil
print(nilValue)

nilValue.ifLet { value in
    print(value)
}























































