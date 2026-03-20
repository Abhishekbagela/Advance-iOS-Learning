//
//  GCD_Examples.swift
//  Learning
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation

class GCDExamples {
    
    func mainQueue() {
        DispatchQueue.main.async {
            print("main queue")
        }
    }
    
    func backgroundQueue() {
        DispatchQueue.global().async {
            print("background queue")
        }
    }
    
}

class SBI {
    
    private var balance: Int = 0
    
    func deposit(amount: Int) {
        print("Deposit Amount \(amount)")
        self.balance += amount
    }
    
    func withdraw(amount: Int) {
        print("Withdraw Amount \(amount)")
        self.balance -= amount
    }
    
    func checkBalance() -> Int {
        print("Balance: \(balance)")
        return balance
    }
}

class TrickyQ {
    
    /**
     if we call this func on main thread then it will first execute Task 1 then Task 2, because main queue is serial or if we run it on global
     queue then both run simultaneously. because global queue is concurrent.
     
     # if run from main queue
     Output: Task 1 then Task 2
     
     # if run from global queue
     Output: Task 1 or Task 2 any one can execute fist no exact order every time
     */
    func scenerio_one() {
        DispatchQueue.main.async {
            //Task 1
            
            DispatchQueue.main.async {
                //Task 1
            }
        }
    }
    
    /**
     it will create a deadlock
     */
    func scenerio_two() {
        
        DispatchQueue.main.sync {
            //Task 1
            
            DispatchQueue.main.sync {
                //Task 1
            }
        }
    }
    
    /**
     it will create a deadlock
     */
    func scenerio_three() {
        DispatchQueue.main.async {
            //Task 1
            
            DispatchQueue.main.sync {
                //Task 1
            }
        }
    }
    
    /**
        it will create a deadlock
     
     
     */
    func scenerio_four() {
        DispatchQueue.main.sync {
            //Task 1
            
            DispatchQueue.main.async {
                //Task 1
            }
        }
    }
}
