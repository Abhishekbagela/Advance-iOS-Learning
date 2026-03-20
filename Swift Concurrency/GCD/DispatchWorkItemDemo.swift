//
//  DispatchWorkItemDemo.swift
//  Advance iOS Learning
//
//  Created by Abhishek Bagela on 17/03/26.
//

import Foundation

class DispatchWorkItemDemo {
    
    func demo1() {
        
        let workItem = DispatchWorkItem {
            print("workItem done")
        }
        
        let anotherWorkItem = DispatchWorkItem {
            print("anotherWorkItem done")
        }
        
        anotherWorkItem.notify(queue: .global()) {
            if !workItem.isCancelled {
                workItem.perform()
            }
        }
        
        if !anotherWorkItem.isCancelled {
            DispatchQueue.global().async(execute: anotherWorkItem)
        }
        
        workItem.cancel()
        
        Task { try await Task.sleep(nanoseconds: 1_000_000_000) }
    }
    
}

class DispatchSourceDemo {
    
    func dispatchSource() {
        var count = 0
        let timer = DispatchSource.makeTimerSource(queue: .global())
        timer.schedule(deadline: .now(), repeating: .seconds(5))
        timer.setEventHandler {
            print("dispatchSource called")
            count += 1
        }
        timer.resume()
        
        if count == 5 {
            timer.cancel()
        }
    }
    
}
