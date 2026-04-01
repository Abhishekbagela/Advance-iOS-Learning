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
let v = [1,4,2,5]
let t = ArrayQuestions().findMissingElements(v)
print("Missing Number: \(t)")
