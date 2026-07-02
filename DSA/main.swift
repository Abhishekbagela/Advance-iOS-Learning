//
//  main.swift
//  DSA
//
//  Created by Abhishek Bagela on 08/01/26.
//


//var ele = [0,5,2,98,4,67,23,65,9,1]

//let out = findMax(ele)
//print(out)

//let out21 = findMin(ele)
//print(out21)

//var ele = [1,4,7,12,45,67,89]
//reverseArrayInPlace(&ele)
//print(ele)

//let array = [1,2,1,2,1]
//print(isPalindrome(array))

//let array = [26,4,2,65,3,23,55]
//print(twoSumOfSortedArray(array, 5))


//print(twoSumOfSortedArray([2,7,11,15], 9))

// --------------- String Based question ---------------
let array = ["owerfl","owfl","ightfl"]
let array1 = ["","flow",""]
let array2 = ["",""]
let array3 = [""]
//print(StringBasedQuestions.longestCommonPrefix(array))
//print(StringBasedQuestions.longestCommonPrefix(array1))
//print(StringBasedQuestions.longestCommonPrefix(array2))
//print(StringBasedQuestions.longestCommonPrefix(array3))

//print(StringBasedQuestions.longestCommonSuffix(array))
//print(StringBasedQuestions.validParentheses("{}"))


//let intArray = [2,5,3,7,4,5,2,1,4,7,8]
//let output = findOccurenceOfElement(intArray)
//print(output)


//let string = "schfsinufchoihf"
//let charArray: [Character] = ["s","c","h","f"]

//let output = findDuplicateFromStringUsingHashing(string, charArray: charArray)
//print(output)
//let output = findVowelCountFromString(string)
//let charArray: [Character] = ["A","D","W","K","I","E","R","W"]
//let output = vowelsCountInCharArray(charArray)
//let output = findVowelCountWithElement(string)
//print(output)
//var array_t = [1,1,2]
//let output = removeDuplicates(&array_t)
//print(output)


//var arrrr = [32,4,53,23,56,21,23,4,52,5]
//var arrrr = [9,8,7,6,5,4,3,2,1]
//selectionShort(array: &arrrr)
//bubbleShort(array: &arrrr)
//let p = Practise()
//p.insertionShort(&arrrr)
//print(arrrr)

//var nums = [-1,-2,-3,-4,-5] // Sorted: -5,-4,-3,-2,-1 - 0,2
//var target = -8

//let result = twoSum3(nums, target: target)
//print(result)

//print(StringBasedQuestions.validParentheses("[)()]"))
//print(StringBasedQuestions.reverseString("Abhishek"))


// STACK

//var stack = Stack<Int>()
//stack.push(1)
//stack.push(2)
//
//stack.allElements?.forEach { element in
//    print(element)
//}
//
//print(stack.pop())
//
//stack.allElements?.forEach { element in
//    print(element)
//}


// ### MATH

//var num = 153
//print(BasicMath.countDigit(&num))
//print(BasicMath.reverseNum(&num))
//print(BasicMath.isPalindromeNumber(&num))
//print(BasicMath.isArmstrongNum(num))

//let array9 = [10,5,10,15,10,5]
//let array9 = [1,2,3]
//print(HashingQuestions.findTheHighestFrequencyOfElements(array9))
//print(HashingQuestions.reverseArray(a: array9))


//MARK: SEARCHING

let even = [2,3,4,6,8,90]
let odd = [3,7,11,13,17,21]
let new = [5,7,7,8,8,10]
//let result = BinarySearchExample.binarySearch(even, searchItem: 4)
//let result = BinarySearchQuestions().findFirstAndLastOccu(array: new, target: 8)
//let result = BinarySearchQuestions().findTotalNumberOfOccu(odd, 11)
//print("result: \(result)")

//let t = Shorting().findMissingNumber(array: [2,1,0,4,5], sizeOfArray: 5)
//let v = [1,4,2,5]
//let t = ArrayQuestions().findMissingElements(v)
//print("Missing Number: \(t)")

var array55 = [2,1,7,3,9,5]
//Shorting().selectionShort3(&array55)
//Shorting().mergeShort1(array: &array55, start: 0, end: array55.count - 1)
//print(array55)

//var str = "hello world, good day"
//print(StringBasedQuestions().capitalize(str))

//MARK: - String -

//let s = StringBasics()
//_ = ArrayProblem20()



//_ = ArrayQuestions("")

//func reverseString(_ str: String) -> String {
//    if str.isEmpty {
//        return str
//    }
//
//    var strPart = ""
//    let last = str.split(separator: " ")
//    
//    for i in stride(from: last.count-1, through: 0, by: -1) {
//        strPart.append(String(last[i] + " "))
//    }
//
//    return strPart
//}


//func reverseString2(_ str: String) -> String {
//    let words = str.split(separator: " ")
//    return words.reversed().joined(separator: " ")
//}

var str = "Hello World"
//print("Outpute: \(reverseString2(str))")
//print("Outpute: \(reverseString(str))")
//StringBasedQuestions.reverseString11(&str)
//print("Outpute: \(str)")
//StringBasedQuestions.reverseWordInString(&str)
//StringBasedQuestions.conversion()
//print("Outpute: \(str)")



//_ = ArrayProblem20()

//_ = StringBasedQuestions()

//_ = RemovedDuplicate()
//_ = ArrayQuestions()

//_ = HashingQuestions()

//let newArr: [Int] = [1,2,9,7,8]

//let o = findSecondLargestOptimised(newArr)
//let o = findSecondSmallestOptimised(newArr)

//print(o)


//var array22 = [3,9,7,1,4]
//var s = 0
//var e = array22.count-1

//print("IsArray Array:", checkIsTheArraySorted(array22))

//quickSort(&array22, s, e)
//quickSort2(array: &array22, start: s, end: e)

//print("IsArray Array:", checkIsTheArraySorted(array22))


// Move Zeros to End
//var array33 = [0,0,3,9,0,7,1,0,4,5]
//print("Old Array:", array33)
//ArrayQuestions().moveZerosToEnd(&array33)
//print("New Array:", array33)

// Union of array

// Find union of two sorted array

let array11 = [1,2,3,4,5,6,7]
let array22 = [1,2,3,4]
//print("Union:", ArrayQuestions().findUnion(array11, array22))

//print("Union:", ArrayQuestions().findUnionOpti(array11, array22))



// LinkedList

//let intList = LinkedList<Int>()
//
//intList.addElementToLast(1)
//intList.addElementToLast(2)
//intList.addElementToLast(3)
//intList.addElementToLast(4)
//intList.addElementToLast(5)
//intList.printLinkedList()
//
//intList.addElementToFirst(6)
//intList.printLinkedList()
//
//intList.removeFirstElement()
//intList.printLinkedList()


//var stringList = SinglyLinkedList<String>()
//stringList.addElementToLast("Abhishek")
//stringList.addElementToLast("Bagela")
//stringList.c
//stringList.printLinkedList()
//stringList.removeFirstElement()
//stringList.removeFirstElement()
//stringList.removeFirstElement()
//stringList.printLinkedList()

//let ll = DoublyLinkedList<String>()
////print(ll.count)
//ll.append("heeel")
//ll.append("Abhi")
////print(ll.count)
//ll.append("Bagela")
//ll.append("Ravi")
//ll.append("Anju")
//ll.append("Navika")
//print(ll.count)

//ll.append("heeel")

//print(ll.print)

//print(ll.node(atIndex: 0).value)
//print(ll.node(atIndex: 1).value)
//print(ll.node(atIndex: 2).value)
//print(ll.node(atIndex: 10))

//ll.insert(value: "Deep", atIndex: 0)
//ll.insert(value: "Vijay", atIndex: 1)
//ll.insert(value: "Karan", atIndex: 6)

//print(ll.print)

//
//ll.remove(from: 0)
//print(ll.print)
//ll.remove(from: 1)
//print(ll.print)

//_ = FindNumberThatAppearsOnceAndOtherTwice()
//_ = ReverseString()
//_ = ReverseWordsOfString()
//_ = Solution()
//_ = SolutionEx()

//for i in 1...5 {
//    for j in i/2...5 {
//        print(" ", terminator: "")
//    }
//    print(String(repeating: "*", count: i))
//}

//enum Country {
////    var name: String
//    
//    
//    
//    var name: String {
//        return "Abhishek Bagela"
//    }
//}
//
//extension Country {
//    
//}

//print(Country.self as Any)
//print(anagram("sweet", "sweew"))


//func anagram(_ first: String, _ second: String) -> Bool {
//
//    guard first.count == second.count else { return false }
//
//    var map: [Character:Int] = [:]
//
//    for char in first {
//        if map.contains(where: { $0.key == char }) {
//            map[char]! += 1
//        } else {
//            map[char] = 1
//        }
//    }
//    
//    print(map)
//    
//    for char in second {
//        if map.contains(where: { $0.key == char && $0.value > 0 }) {
//            map[char]! -= 1
//        } else {
//            return false
//        }
//    }
//    
//    print(map)
//    
//    return true
////    for i in 0..<first.count {
////        let index = first.index(first.startIndex, offsetBy: i)
////        if map.contains(where: { $0.key == first[index] }) {
////            map[first[index], default: 0] += 1
////        } else {
////            map[first[index]] = 1
////        }
////    }
//
////    for i in 0..<second.count {
////        let index = second.index(second.startIndex, offsetBy: i)
////        if map.contains(where: { $0.key == second[index] }) {
////            map[first[index]] = -1
////        } else {
////            return false
////        }
////    }
//    
////    return true
//}

//print(validPalindrom("ababa"))
//
//func validPalindrom(_ original: String) -> Bool {
//
//    guard !original.isEmpty else {
//        return false
//    }
//
//    var reversed = ""
//    for i in stride(from: original.count-1, through: 0, by: -1) {
//        let index = original.index(original.startIndex, offsetBy: i)
//        reversed.append(original[index])
//    }
//    
//    if reversed == original {
//        return true
//    }
//    
//    return false
////    return original == String(first.reversed())
//}
//reverseDic(["a":1,"b":2,"c":3])
//
//func reverseDic(_ dic: [String:Int]) {
//    let reserved = Dictionary(uniqueKeysWithValues: dic.map { ($1, $0) })
//    print(reserved)
//}
//
//// array - []
//let array001: [String] = []
//let array002: Array<String> = []
//let array003 = Array([""])
//
//// map/dic - [:]
//let dic001: [String: Int] = [:]
//let dic002: Dictionary<String, Int> = [:]
//// set - ()
//
//let set001: Set<Int> = Set<Int>()
//let set002: Set<Int> = []

// tuple - {}


let o = IsPalindrom()











