//
//  main.swift
//  HigherOrderFunc
//
//  Created by Abhishek Bagela on 03/02/26.
//

import Foundation

let array = [1,2,3,4,5]
let array2: [Any] = ["Vihan",2,"Ram",4,5.0]


//MARK: Higher Order func
//let arrayElementAdd1 = array.map { $0 + $0 } // return array - element add with themself
//var arrayElementAdd2 = array.map { e in // it also return same output as above
//    e + e
//}
var arrayElementAdd3 = array.map(+ )  // it also return same output as above

//print(arrayElementAdd3)

let stringArray = array.map({ String($0) })
//print(stringArray)

let intArray = array2.map({ $0 as? Int })  // 1: transformed and return optional array due to casting.
let intArray2 = array2.compactMap({ $0 as? Int }) // 1: it transform the array, 2: it removed the nil values and return non-optional array.
//print(intArray)
//print(intArray2)

//let filter1 = array.filter { e in
//    if e < 0 {
//        return true
//    }
//    return false
//}
//print(filter1)

//It will return the combination of collection into single one.


let newArray = [
    [2,3,4,5],
    [2,3,4,5],
//    ["Name","firstName","lastName","fullName"],
//    [12.3, 45.33]
]

//let flatMap = newArray.flatMap({ $0 }) //Return: same array with combine both internal array
//print(flatMap)

// It will combine all elements of array and only return the array data type, like if input is [String] the return String
//var arrayAdd = array.reduce(0, +) //first param is a initial value, second is the operation that we want to perform


//print(arrayAdd)
//
//var array1 = [1,2,3,4,5]
//let result = array1.myMap({ $0 * 2 })
////print(result)
//
//var array3 = [1,2,3,4,5]
//let result2 = array3.myFilter { element in
//    element % 2 == 0
//}
////print(result2)
//
//array3.myForEach { element in
//    print(element)
//}

var int_Array = [1,2,3,4,5]





