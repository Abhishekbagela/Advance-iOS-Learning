//
//  Custom_Pub_Sub.swift
//  Combine_framework
//
//  Created by Abhishek Bagela on 06/04/26.
//

import Foundation
import Combine

//MARK: Publisher

struct TimerPublisher: Publisher {
    typealias Output = Date
    
    typealias Failure = Never  // this publisher never errors
    
    let interval: TimeInterval
    
    func receive<S>(subscriber: S) where S : Subscriber, Never == S.Failure, Date == S.Input {
        
        let subscription = TimerSubscription(subscriber: subscriber, interval: interval)
        subscriber.receive(subscription: subscription)
    }
    
}

//MARK: Subscription

final class TimerSubscription<S: Subscriber>: Subscription where S.Input == Date, S.Failure == Never {
    
    private var subscriber: S?
    private var timer: Timer?
    private var interval: TimeInterval
    
    init(subscriber: S, interval: TimeInterval) {
        self.subscriber = subscriber
        self.interval = interval
    }
    
    // Subscriber calls this to request values
    // demand.max(nil) means "unlimited"
    func request(_ demand: Subscribers.Demand) {
        guard demand > 0 else { return }
        
        Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            _ = self?.subscriber?.receive(Date())
        }
    }
    
    // Called when subscriber cancels (e.g. AnyCancellable deinits)
    func cancel() {
        timer?.invalidate()
        timer = nil
        subscriber = nil // break the reference
    }
}


//MARK: Subscriber

final class PriceSubscriber: Subscriber {
    
    typealias Input = Double
    
    typealias Failure = Never
    
    // Tell the publisher: give me unlimited values
    func receive(subscription: any Subscription) {
        subscription.request(.unlimited)
    }
    
    // Called for each value
    func receive(_ input: Double) -> Subscribers.Demand {
        print("Price: \(input)")
        return .none // don't request more beyond original demand
    }
    
    // Called when stream completes or errors
    func receive(completion: Subscribers.Completion<Never>) {
        print("Stream ended")
    }
    
}

class PriceService {
    
    private let subject = PassthroughSubject<Double, Error>()
    
    var pricePublisher: AnyPublisher<Double, Error> {
        subject.eraseToAnyPublisher()
    }
    
    func didReceivePrice(_ price: Double) {
        subject.send(price)
    }
    
    func didFail(_ error: Error) {
        subject.send(completion: .failure(error))
    }
}



