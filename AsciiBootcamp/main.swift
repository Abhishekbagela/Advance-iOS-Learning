//
//  main.swift
//  AsciiBootcamp
//
//  Created by Abhishek Bagela on 18/02/26.
//

import Foundation


// What is ascii - it is a american standard code for information interchange, which beasicly used to exchange information in codes.

// like - 65 is the ascii value to capital A and 97 is for small a. so for all the symbols there a ascii values those represent this characters.

// in swift

/*
 MARK: Converting Strings to ASCII Values
 
Swift's String type is built on Unicode, meaning each character can represent a wide range of symbols. For characters within the standard ASCII range, their Unicode scalar values directly correspond to their familiar ASCII numerical representations. You can access these values by iterating through a string's unicodeScalars collection.

For instance, to get the ASCII values for each character in a string:

 let myString = "Hello"
 for char in myString.unicodeScalars {
     print("\(char.value)")
 }
 // Output: 72, 101, 108, 108, 111
 
 MARK: Converting ASCII Values Back to Characters
 
 Swift makes it straightforward to convert numeric ASCII values back into their corresponding characters. This is achieved by first creating a UnicodeScalar from the numeric value, and then initializing a Character from that scalar. Swift's type safety handles the underlying conversion.

 For instance, to get the character 'A' from its ASCII value of 65:
 
 let asciiValue: UInt32 = 65 // ASCII for 'A'
 if let scalar = UnicodeScalar(asciiValue) {
     let char = Character(scalar)
     print(char) // Output: A
 }
 
 A common pitfall is neglecting to check if the UnicodeScalar initializer successfully produces a scalar. If you pass a value outside the valid range for Unicode scalars (which includes ASCII), the initializer will return nil. Always safely unwrap the result.

 Ensure you're validating your input values to prevent unexpected nil results when converting numeric codes back to characters.
*/

let str = "ABHISHEK"
var asciiArray: [UInt32] = []
var reverseString = ""

print("Original String: \(str)")

for ascii in str.unicodeScalars {
//    print(ascii.value)
    asciiArray.append(ascii.value)
}
print("asciiArray: \(asciiArray)")

for ascii in asciiArray {
//    print(ascii)
    if let scalar = UnicodeScalar(ascii) {
        let char = Character(scalar)
        reverseString.append(char)
    }
}

print("reverseString: \(reverseString)")
//let char: Character = "A"
//print(char.asciiValue)




