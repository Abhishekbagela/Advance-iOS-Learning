//
//  CustomQueue.swift
//  Advance iOS Learning
//
//  Created by Abhishek Bagela on 12/03/26.
//

import Foundation
import Dispatch


class CustomQueue {
    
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

