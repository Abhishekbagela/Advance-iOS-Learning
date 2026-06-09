//
//  FactoryDesignPattern.swift
//  Design Patterns
//
//  Created by Abhishek Bagela on 28/05/26.
//

import Foundation

enum PaymentType {
    case stripe
    case razorPay
    case UPI
    case netBanking
}

protocol PaymentProvider {
    func makePayment(_ amount: Double)
}

class Stripe: PaymentProvider {
    
    func makePayment(_ amount: Double) {
        print("\(amount) Rs. Payment processed via Stripe")
    }
    
}

class RazorPay: PaymentProvider {
    
    func makePayment(_ amount: Double) {
        print("\(amount) Rs. Payment processed via RazorPay")
    }
    
}

class UPI: PaymentProvider {
    
    func makePayment(_ amount: Double) {
        print("\(amount) Rs. Payment processed via UPI")
    }
    
}

class NetBanking: PaymentProvider {
    
    func makePayment(_ amount: Double) {
        print("\(amount) Rs. Payment processed via NetBanking")
    }
    
}

struct PaymentFactory {
    
    static func givePaymentProvider(of type: PaymentType) -> PaymentProvider {
        switch type {
        case .stripe:
            Stripe()
        case .razorPay:
            RazorPay()
        case .UPI:
            UPI()
        case .netBanking:
            NetBanking()
        }
    }
    
}
