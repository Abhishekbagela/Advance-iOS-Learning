//
//  CustomQueue.swift
//  Advance iOS Learning
//
//  Created by Abhishek Bagela on 12/03/26.
//

import Foundation
import Dispatch


class CustomQueue {
    
    init() {
        operationQueue()
    }
    
    func customQueueEx1() {
        
        let q = DispatchQueue(label: "custom.serial.queue") //, qos: .background, attributes: .concurrent
        let q2 = DispatchQueue(label: "custom.serial.queue") //, qos: .background, attributes: .concurrent
        
        // deadlock
        q2.async {
            print("task 1 - async")
            q.sync {
                print("deadlock - task 1 sync")
            }
        }
        
        q.async {
            print("task 2 - sync")
        }
        
        Task {
            try await Task.sleep(nanoseconds: 1_000_000_000)
        }
        
//        q.async {
//            print("task 2 - sync")
//        }
//        
//        q.async {
//            print("task 2")
//        }
//        
//        q.async {
//            print("task 3")
//        }
        
//        try? await Task.sleep(nanoseconds: 1_000_000_000)
    }
    
    func serialQueue1() {
        let queue = DispatchQueue(label: "new.serial.queque")
//        let semaphore = DispatchSemaphore(value: 1)
        var name = ""
        queue.sync {
            print("task 1")
            name = "Abhishek Bagela"
//            Thread.sleep(forTimeInterval: 1.0)
            
//            Task {
//                print("task 1")
//                try? await Task.sleep(nanoseconds: 1_000_000_000)
//            }
        }
        
        queue.sync {
            print("task 2")
            print(name)
        }
        
    // NOTE: it we don't add the Thread.sleep then we don't see the output on console. because the app or system will not wait to complete the task execution due to its async nature. task finish the execution but because the second task in the queue and not start the execution immediately
        queue.async {
            print("async task 1")
            Thread.sleep(forTimeInterval: 1.0)
        }
        
        queue.async {
            print("async task 2")
//            Thread.sleep(forTimeInterval: 1.0)
        }
        
//        Thread.sleep(forTimeInterval: 2.0)
    }
    
    func concurrentQueue() {
        
        let queue = DispatchQueue(label: "concurrentQueue", attributes: .concurrent)
        
        queue.sync {
            print("sync task 1")
            
        }
        
        queue.sync {
            print("sync task 2")
//            Thread.sleep(forTimeInterval: 1.0)
        }
        
        queue.async {
            print("async task 1")
            Thread.sleep(forTimeInterval: 1.0)
        }
        
        queue.async {
            print("async task 2")
        }
        
//        Thread.sleep(forTimeInterval: 1.0)
    }
    
    
    func customQ() {
        
        let queue = DispatchQueue(label: "DispatchQueue", qos: .background)
        queue.sync {
            
        }
        
    }
    
    func dispatchGroup() {
        
        let group = DispatchGroup()
        let queue = DispatchQueue(label: "queue", qos: .background, attributes: .concurrent)
        
        group.enter()
        queue.async {
            //download the image
            
            group.leave()
        }
        
        group.enter()
        queue.async {
            //download the pdf
            group.leave()
        }
        
        // Another
        
        queue.async(group: group) {
            
        }
        
        group.notify(queue: .main) {
            // perform final operation
        }
    }
    
    
    func operationQueue() {

        let queue = OperationQueue()
        
        let block = BlockOperation {
            print("BlockOperation")
        }
        
        queue.addOperation(block)
        
//        queue.addBarrierBlock {
//            print("addBarrierBlock")
//        }
        
    }
    
}

final class ThreadSafe_CacheManager<Key: Hashable, Value> {
    
    private var cache: [Key:Value] = [:]
    private var queue = DispatchQueue(label: "queue.concurrent", attributes: .concurrent)
    
    func read(key: Key) -> Value? {
        queue.sync {
            cache[key]
        }
    }
    
    func write(key: Key, value: Value) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            self.cache[key] = value
        }
    }
}

