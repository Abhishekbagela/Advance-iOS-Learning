//
//  main.swift
//  ResultBuilder
//
//  Created by Abhishek Bagela on 03/05/26.
//

import Foundation
import SwiftUI

// It is a feature that allows to create DSL(Domain Specific Language). It works by transforming a sequence of statements inside a code block into a single, cohesive result value

@resultBuilder
struct SimpleStringBuilder {
    static func buildBlock(_ parts: String...) -> String {
        return parts.joined(separator: " ")
    }
}

@SimpleStringBuilder
func makeSentence() -> String {
    "Swift"
    "SwiftUI"
    "Combine"
}

print(makeSentence())

@resultBuilder
struct CombineViewsHorizontally {
    static func buildBlock(_ views: any View...) -> [AnyView] {
        views.map( { AnyView($0) })
//        HStack {
//            views as any View
//        }
    }
}

@CombineViewsHorizontally
//func UserDetailsView() {
//    Text("Name")
//    Text("Age")
//    Text("City")
//}
