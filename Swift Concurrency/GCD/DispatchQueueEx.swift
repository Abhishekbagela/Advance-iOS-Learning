//
//  DispatchQueueEx.swift
//  DSA
//
//  Created by Abhishek Bagela on 13/03/26.
//

import Foundation
import Dispatch

class DispatchQueueEx {
    
    func mainQueue() {
        // Main Queue
        DispatchQueue.main.async {
            //Ui update goes here
        }
    }
    
    func globalQueue() {
        // Global Queue
        /*
         // UI responsiveness
         DispatchQueue.global(priority: .userInteractive).async {}
         
         // User-triggered tasks
         DispatchQueue.global(priority: .userInitiated).async {}
         
         // Default priority
         DispatchQueue.global(priority: .default).async {}
         
         // Long running
         DispatchQueue.global(priority: .utility).async {}
         
         // Low priority work
         DispatchQueue.global(priority: .background).async {}
        */
        DispatchQueue.global().async {
            // long running task
        }
    }
    
    func customSerialQueue() {
        // Serial Queue
        let serialQueue = DispatchQueue(label: "com.customQueue")
        serialQueue.async { // non-bloking
            
        }
        
        serialQueue.sync { // blocking
            
        }
    }
    
    func customConcurrentQueue() {
        // Concurrent Queue
        let concurrentQueue = DispatchQueue(label: "com.concurrentQueue", attributes: .concurrent)
        concurrentQueue.async {
            
        }
        
        concurrentQueue.sync {
            
        }
    }
    
    func customHighProrityConcurrentQueue() {
        // Concurrent Queue
        let highPriorityQueue = DispatchQueue(
            label: "com.concurrentQueue",
            qos: .userInitiated,
            attributes: .concurrent
        )
        
        highPriorityQueue.async {
            
        }
        
        highPriorityQueue.sync {
            
        }
    }
   
    
    // DispatchWorkItem - To create a cancellable task
    func dispatchWorkItem() {
        var workItem: DispatchWorkItem?
        
        workItem = DispatchWorkItem(block: {
            // do work here
        })
        
        if (workItem?.isCancelled == false) {
            workItem?.cancel()
        }
        
        guard let workItem = workItem else {
            return
        }
        
        DispatchQueue.global().async(execute: workItem)
    }
    
    
    
}

class Counter {
    private var value = 0
    // add what you need here
    
    private var serialQueue = DispatchQueue(label: "com.serial.queue")
    
    func increment() {
        // make this thread-safe
        serialQueue.async { [weak self] in
            self?.value += 1
        }
    }
    
    var count: Int {
        // make this thread-safe
        serialQueue.sync {
            return value
        }
    }
    
    func loadProfile(
        userID: String,
        completion: @escaping (User?, [Post]?, [User]?, Error?) -> Void
    ) {
        
        let group = DispatchGroup()
        let queue = DispatchQueue(label: "queue.concurrent", qos: .background, attributes: .concurrent)
        
        var user: User?
        var posts: [Post]?
        var friends: [User]?
        var error: Error?
        
        // call api to get the user
        group.enter()
        APIClient.getUser { result in
            defer { group.leave() }
            
            queue.sync {
                switch result {
                case .success(let u):
                    user = u
                case .failure(let e):
                    if error == nil {
                        error = e
                    }
                }
            }
        }
        
        // call api to get the posts
        group.enter()
        APIClient.getPosts() { result in
            defer { group.leave() }
            
            queue.sync {
                switch result {
                case .success(let p):
                    posts = p
                case .failure(let e):
                    if error == nil {
                        error = e
                    }
                }
            }
        }
        
        // call api to get the friends
        group.enter()
        APIClient.getFriends() { result in
            defer { group.leave() }
            
            queue.sync { // to protect the shared 'error' var, from race condition
                switch result {
                case .success(let f):
                    friends = f
                case .failure(let e):
                    if error == nil {
                        error = e
                    }
                }
            }
        }
        
        group.notify(queue: .main) {
            completion(user, posts, friends, error)
        }
    }
    
    func downloadAll(urls: [URL], completion: @escaping ([Data]) -> Void) {
        // max 4 concurrent downloads
        
        let semaphore = DispatchSemaphore(value: 4) // it's only allow max 4 threads
        let group = DispatchGroup() // to notify when all tasks completes
        let queue = DispatchQueue(label: "serial") //
        var dataArray: [Data] = []
        
        for url in urls {
            group.enter()
            
            APIClient.imageDownload(url) { data in
                semaphore.wait() // it decrease (available) the thread count -1
                
                defer {
                    semaphore.signal() // always release, even on error
                    group.leave()
                }
                
                queue.sync {
                    dataArray.append(data)
                }
            }
        }
        
        group.notify(queue: .main) {
            completion(dataArray)
        }
    }
}

struct User: Codable {
    
}

struct Post: Codable {
    
}

struct APIClient {
    
    static func getUser(_ completion: @escaping (Result<User, Error>) -> Void) {
        DispatchQueue.global(qos: .userInitiated)
            .asyncAfter(deadline: .now() + 2) {
                completion(Result.success(User()))
            }
    }
    
    static func getPosts(_ completion: @escaping (Result<[Post], Error>) -> Void) {
        DispatchQueue.global(qos: .userInitiated)
            .asyncAfter(deadline: .now() + 2) {
                completion(Result.success([Post]()))
            }
    }
    
    static func getFriends(_ completion: @escaping (Result<[User], Error>) -> Void) {
        DispatchQueue.global(qos: .userInitiated)
            .asyncAfter(deadline: .now() + 2) {
                completion(Result.success([User]()))
            }
    }
    
    static func imageDownload(_ url: URL, completion: @escaping (Data) -> Void) {
        DispatchQueue.global(qos: .userInitiated)
            .asyncAfter(deadline: .now() + 2) {
                completion(Data())
            }
    }
}

//Build a Debouncer class. It should delay execution by a given interval and cancel any previously pending work when called again.

class Debouncer {
    
    private var workItem: DispatchWorkItem?
    private var queue: DispatchQueue
    
    init(queue: DispatchQueue) {
        self.queue = queue
    }
    
    func debounce(interval: TimeInterval, action: @escaping () -> Void) {
        workItem?.cancel()
        workItem = DispatchWorkItem(block: action)
        queue.asyncAfter(
            deadline: .now() + interval,
            execute: workItem!
        )
    }
}


//Build a generic thread-safe cache using the reader-writer pattern. Support get, set, and remove. Reads should be concurrent; writes exclusive.

final class Cache<Key: Hashable, Value> {
//    private var cache: NSCache<Key, AnyObject> = NSCache()
    private var cache: [Key:Value] = [:]
    
    private var lock = NSLock()
    private var queue = DispatchQueue(label: "cache.queue")
    
    func get(_ key: Key) -> Value? {
        lock.lock()
        var value: Value?
        
        defer {
            self.lock.unlock()
        }
        
        queue.async { [weak self] in
            guard let self = self else { return }
            value = self.cache[key]
        }
        return value
    }
    
    func set(_ key: Key, value: Value) {
        lock.lock()
        
        defer {
            lock.unlock()
        }

        queue.sync {
            cache[key] = value
        }
    }
    
    func remove(_ key: Key) {
        lock.lock()
        
        defer {
            lock.unlock()
        }
        
        queue.sync {
            _ = cache.removeValue(forKey: key)
        }
    }
    
    func clear() {
        lock.lock()
        
        defer {
            lock.unlock()
        }
        
        queue.sync {
            cache.removeAll()
        }
    }
}


final class Cache2<Key: Hashable, Value> {
    private var cache: [Key:Value] = [:]
    private var queue = DispatchQueue(
        label: "cache.concurrent",
        attributes: .concurrent
    )
    
    func get(_ key: Key) -> Value? {
        queue.sync {
            self.cache[key]
        }
    }
    
    func set(_ key: Key, value: Value) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            self.cache[key] = value
        }
    }
    
    func remove(_ key: Key) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            _ = self.cache.removeValue(forKey: key)
        }
    }
    
    func clear() {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            self.cache.removeAll()
        }
    }
}


