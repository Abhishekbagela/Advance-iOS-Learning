//
//  Protocol+Extension.swift
//  Protocol-Oriented Swift + Generics
//
//  Created by Abhishek Bagela on 10/03/26.
//

import Foundation

protocol Person {
    var name: String { get }
}

extension Person {
    var name: String {
        ""
    }
}
