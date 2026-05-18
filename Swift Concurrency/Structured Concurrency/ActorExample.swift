//
//  ActorExample.swift
//  Advance iOS Learning
//
//  Created by Abhishek Bagela on 29/04/26.
//

import Foundation

actor BankAccount {
    
    private(set) var balance: Double = 0.0
    
    func deposit(_ amount: Double) {
        balance += amount
    }
    
    func withdraw(_ amount: Double) {
        balance -= amount
    }
    
    func currentBalance() -> Double {
        return balance
    }
}

class ActorExample {
    
    init() {
        
        let queue = DispatchQueue(label: "queue.my", attributes: .concurrent)
        let semaphore = DispatchSemaphore(value: 3)
        
        
        
//        for i in 1...10 {
//            queue.async {
//                semaphore.wait()
//                Task {
//                    print("----------- Task: \(i) -----------")
//                    let bankAccount = BankAccount()
//                    let balance = await bankAccount.currentBalance()
//                    print("Balance", balance)
//                    
//                    await bankAccount.deposit(100)
//                    print("After Deposit Balance ", await bankAccount.currentBalance())
//                    
//                    await bankAccount.withdraw(20)
//                    print("After Withdraw Balance ", await bankAccount.currentBalance())
//                }
//                semaphore.signal()
//            }
//        }
        
//        queue.async {
//            semaphore.wait()
//            Task {
//                print("----------- Task: 2 -----------")
//                let bankAccount = BankAccount()
//                let balance = await bankAccount.currentBalance()
//                print("Balance", balance)
//                
//                await bankAccount.deposit(100)
//                print("After Deposit Balance ", await bankAccount.currentBalance())
//                
//                await bankAccount.withdraw(20)
//                print("After Withdraw Balance ", await bankAccount.currentBalance())
//            }
//            semaphore.signal()
//        }
//        
//        queue.async {
//            semaphore.wait()
//            Task {
//                print("----------- Task: 3 -----------")
//                let bankAccount = BankAccount()
//                let balance = await bankAccount.currentBalance()
//                print("Balance", balance)
//                
//                await bankAccount.deposit(100)
//                print("After Deposit Balance ", await bankAccount.currentBalance())
//                
//                await bankAccount.withdraw(20)
//                print("After Withdraw Balance ", await bankAccount.currentBalance())
//            }
//            semaphore.signal()
//        }
//        
////        Thread.sleep(forTimeInterval: 1)
//        
//        queue.async {
//            semaphore.wait()
//            Task {
//                print("----------- Task: 4 -----------")
//                let bankAccount = BankAccount()
//                let balance = await bankAccount.currentBalance()
//                print("Balance", balance)
//                
//                await bankAccount.deposit(100)
//                print("After Deposit Balance ", await bankAccount.currentBalance())
//                
//                await bankAccount.withdraw(20)
//                print("After Withdraw Balance ", await bankAccount.currentBalance())
//            }
//            semaphore.signal()
//        }
//        
//        queue.async {
//            semaphore.wait()
//            Task {
//                print("----------- Task: 5 -----------")
//                let bankAccount = BankAccount()
//                let balance = await bankAccount.currentBalance()
//                print("Balance", balance)
//                
//                await bankAccount.deposit(100)
//                print("After Deposit Balance ", await bankAccount.currentBalance())
//                
//                await bankAccount.withdraw(20)
//                print("After Withdraw Balance ", await bankAccount.currentBalance())
//            }
//            semaphore.signal()
//        }
        
//        Thread.sleep(forTimeInterval: 2)
    }
}

