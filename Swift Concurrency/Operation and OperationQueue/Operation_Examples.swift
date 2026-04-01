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
    
}
