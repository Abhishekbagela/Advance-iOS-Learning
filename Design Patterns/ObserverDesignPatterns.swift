//
//  ObserverDesignPatterns.swift
//  Design Patterns
//
//  Created by Abhishek Bagela on 28/05/26.
//

import Foundation

protocol Observer {
    func notify(_ title: String)
}

class YoutubeChannel {
    var observers: [Observer] = []
    
    func subscribe(_ observer: Observer) {
        observers.append(observer)
    }
    
    func uploadVideo(_ title: String) {
        print("Video uploaded: \(title)")
        notifyAll(title)
    }
    
    func notifyAll(_ title: String) {
        observers.forEach { observer in
            observer.notify(title)
        }
    }
}

class Subscriber: Observer {
    
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func notify(_ title: String) {
        print("\(name) Notification received: \(title)")
    }
    
}
