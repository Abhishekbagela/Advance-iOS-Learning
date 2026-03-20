//
//  BasicMath.swift
//  DSA
//
//  Created by Abhishek Bagela on 13/03/26.
//

import Foundation

class BasicMath {
    
    /**
     it will take a number the return count of digits in that num
     */
    static func countDigit(_ num: inout Int) -> Int {
        var count = 0
        
        while(num > 0) {
            count += 1
            num = num / 10
        }
        
        return count
    }
    
    static func reverseNum(_ num: inout Int) -> Int {
        var reverseNum = 0
        
        while(num > 0) {
            let lastDigit = num % 10
            reverseNum = (reverseNum * 10) + lastDigit
            num = num / 10
        }
        
        return reverseNum
    }
    
    // A number which is same after reversing that number
    static func isPalindromeNumber(_ num: inout Int) -> Bool{
        let copy = num
        var reversedNum = 0
        
        while(num > 0) {
            let lastDigit = num % 10
            reversedNum = (reversedNum * 10) + lastDigit
            num = num / 10
        }
        
        if reversedNum == copy {
            return true
        }
        return false
    }
    
    static func isArmstrongNum(_ num: Int) -> Bool {
        var copy = num // to tack the modification of number
        var count = 0
        
        while(copy > 0) {
            count += 1
            copy /= 10
        }
        
        copy = num // reset last modified copy for new modification
        var sum = 0
        while(copy > 0) {
            let lastDigit = copy % 10
                        
            //To find the power of each digit till total number of digit in num
            var product = 1
            for _ in 1...count {
                product *= lastDigit
            }
            
            // sum all the digit pow
            sum += product
            copy /= 10
        }
        
        return num == sum
    }
    
    
    static func isPrimeNum(_ num: Int) -> Bool {
        if num > 0 && num % num == 0 && num % 1 == 0 {
            return true
        }
        
        return false
    }
}

