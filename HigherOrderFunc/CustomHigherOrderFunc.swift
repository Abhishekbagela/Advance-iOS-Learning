//
//  CustomHigherOrderFunc.swift
//  HigherOrderFunc
//
//  Created by Abhishek Bagela on 02/03/26.
//

import Foundation

extension Sequence {
    
    func myMap(_ completion: (Element) -> Element) -> [Element] {
        var result: [Element] = []
        
        for element in self {
            result.append(completion(element))
        }
        return result
    }
    
    func myFilter(_ completion: (Element) -> Bool) -> [Element] {
        var result: [Element] = []
        
        for element in self {
            if completion(element) {
                result.append(element)
            }
        }
        return result
    }
 
    func myForEach(_ completion: (Element) -> ()) {
        for element in self {
            completion(element)
        }
    }
    
}


//var array1 = [1,2,3,4,5]
//let result = array1.myMap({ $0 * 2 })
//print(result)


//var array1 = [1,2,3,4,5]
//let result = array1.filter { element in
//    element % 2 == 0
//}
//
//var array4 = [1,2,3,4,5]
//let result2 = array3.myFilter { element in
//    element % 2 == 0
//}



