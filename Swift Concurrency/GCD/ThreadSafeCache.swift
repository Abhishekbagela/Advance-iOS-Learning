//
//  ThreadSafeCache.swift
//  Swift Concurrency
//
//  Created by Abhishek Bagela on 01/07/26.
//

import Foundation

//MARK: Using GCD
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

//MARK: Using actor
actor ActorCacheManager<Key: Hashable, Value> {
    
    private var cache: [Key:Value] = [:]
    
    // nonisolated - allows parrallel read.
    nonisolated func read(key: Key) async -> Value? {
        return await cache[key]
    }
    
    func write(key: Key, value: Value) {
        cache[key] = value
    }
    
}


//MARK: Using NSLock

final class NSLockCacheManager<Key: Hashable, Value> {
    
    private var cache = [Key:Value]()
    private var lock = NSLock()
    
    // Here the lock will not allow the read/write concurently.
    
    func read(key: Key) -> Value? {
        lock.lock()
        defer {
            lock.unlock()
        }
        return cache[key]
    }
    
    func write(key: Key, value: Value) {
        lock.lock()
        defer {
            lock.unlock()
        }
        cache[key] = value
    }
    
}

//MARK: Using NSCache

final class NSCacheCacheManager<Key: AnyObject, Value: AnyObject> {
    
    private var cache = NSCache<Key, Value>()
    
    func read(key: Key) -> Value? {
        return cache.object(forKey: key)
    }
    
    func write(key: Key, value: Value) {
        cache.setObject(value, forKey: key)
    }
}










