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


// LinkedList


let third = Node(data: 3, node: nil)
let second = Node(data: 2, node: third)
let first = Node(data: 1, node: second)

let linkedList = LinkedList(node: first)
linkedList.printLinkedList()
linkedList.addNode(Node(data: 4))
linkedList.printLinkedList()


