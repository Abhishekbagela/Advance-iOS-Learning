//
//  main.swift
//  Concurrency
//
//  Created by Abhishek Bagela on 17/12/25.
//

import Foundation
import SwiftUI

//actor Counter {
//    private var value = 0
//
//    func incrementValue(by to: Int) {
//        value += to
//    }
//}
//
//let c = Counter()
//Task {
//    await c.incrementValue(by: 1)
//}


//func doAsyncWork(_ id: Int) async {
//    let priority = Task.currentPriority
//    print("Task \(id) started (priority: \(priority))")
//    try? await Task.sleep(nanoseconds: 500_000_000)
//    print("Task \(id) finished (priority: \(priority))")
//}
//
//func runTask() async {
////    Task {
//        await withTaskGroup(of: Void.self) { group in
//            for i in 1...20 {
//                group.addTask { await doAsyncWork(i) }
//            }
//        }
//    }
//}

//Task {
//    await runTask()
//}


//let gcd = GCDExamples()
//gcd.mainQueue()
//gcd.backgroundQueue()


//let sbi = SBI()

//MARK: Here all operation performed on main thread. so it works fine because main thread is serial.
//sbi.deposit(amount: 100)
//sbi.withdraw(amount: 50)
//sbi.deposit(amount: 200)
//sbi.withdraw(amount: 500)
//_ = sbi.checkBalance()


//DispatchQueue.global().async {
//    sbi.deposit(amount: 100)
//    sbi.withdraw(amount: 50)
//}
//
//DispatchQueue.global().async {
//    sbi.deposit(amount: 200)
//    sbi.withdraw(amount: 500)
//}
//
//DispatchQueue.global().async {
//    _ = sbi.checkBalance()
//}

import Dispatch

//let concurrent = DispatchQueue(label: "queue", attributes: .concurrent)
//let semaphore = DispatchSemaphore(value: 1)
//
//concurrent.async {
//    semaphore.wait()
//    sbi.deposit(amount: 100)
//    sbi.withdraw(amount: 50)
//    semaphore.signal()
//}
//
//concurrent.async {
//    semaphore.wait()
//    sbi.deposit(amount: 200)
//    sbi.withdraw(amount: 500)
//    semaphore.signal()
//}
//
//concurrent.async {
//    semaphore.wait()
//    _ = sbi.checkBalance()
//    semaphore.signal()
//}


//let c = CustomQueue()
//c.customQueueEx1()
//c.serialQueue1()
//c.concurrentQueue()


//let source = DispatchSourceDemo()
//source.dispatchSource()

//let d = Debouncer(queue: .global())
//d.debounce(interval: 0.2) {
//    print("debounce done")
//}

//let workItem = DispatchWorkItemDemo()
//workItem.demo1()

//MARK: OperationQueue

//let op = OperationDemo()
//op.op1()
//op.blockOperationQueue()
//_ = OperationDemo2()
//_ = CustomQueue()

_ = ActorExample()
