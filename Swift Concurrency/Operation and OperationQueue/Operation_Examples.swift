//
//  Operation_Examples.swift
//  Learning
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation

class OperationDemo {
    
    func blockOperationQueue() {
        
        let operation = OperationQueue()
        
        let block1 = BlockOperation {
            print("block 1...")
        }
        
        let block2 = BlockOperation {
            print("block 2...")
        }
        
        operation.addOperations([block1, block2], waitUntilFinished: false)
    }
    
    func operationQueue() {
        
        let op = OperationQueue()
        op.maxConcurrentOperationCount = 4
        op.qualityOfService = .background
        op.name = "operationQueue.queue.background"
//        op.addOperation {
//            
//        }
        
        let o = Operation()
        op.addOperation(o)
        
        let o1 = Operation()
        o1.completionBlock = {
            
        }
        
        let o2 = Operation()
        let o3 = Operation()
        let o4 = Operation()
        let o5 = Operation()
        
        op.addOperations([o1,o2,o3,o4,o5], waitUntilFinished: false)
    }

    func op1() {
        
        let queue = OperationQueue()
        queue.addOperation {
//            Thread.sleep(forTimeInterval: 1_000_000_000)
            print("Task 1")
        }
        
        queue.addOperation {
//            Thread.sleep(forTimeInterval: 1_000_000_000)
            print("Task 2")
        }
    }
        
    
    
        
}


class OperationDemo2 {
    
    // GCD
    
    init() {
        
        // Serial
//        DispatchQueue.main.async {
//           print("")
//        }
//        
//        // Concurrent
//        DispatchQueue.global().async {
//            
//        }
        
        // Serial by default
//        let serial = DispatchQueue(label: "custom.queue")
//        DispatchQueue.global().async {
//            serial.sync {
//                print("serial.sync Thread.isMainThread", Thread.isMainThread)
//    //            serial.sync {
//    //                print("inside serial sync")
//    //            }
//                DispatchQueue.main.async {
//                    print("Thread.isMainThread", Thread.isMainThread)
//                    print("inside main sync")
//                }
//                print("serial sync")
//            }
//        }
//        
//        serial.async {
//            print("serial async")
//        }
//        
//        Thread.sleep(forTimeInterval: 1_000_000)
        
//        // Concurrent custom queue //, target: .main
//        let concurrent = DispatchQueue(label: "custom.queue", attributes: .concurrent)
//        
//        concurrent.sync {
//            print("concurrent sync")
//        }
//        
//        concurrent.async {
//            print("concurrent async")
//        }
//        
        
        
    }
    
    
    
}
