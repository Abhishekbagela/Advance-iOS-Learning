//
//  main.swift
//  Design Patterns
//
//  Created by Abhishek Bagela on 28/05/26.
//

import Foundation

//MARK: Delegation

// Class based delegate

//let manager = TextFieldManager()
//let handler = TextFieldHandler()

//manager.delegate = handler
//manager.didTextFieldChange()

// Struct based delegate

//var manager = TextFieldManager()
//var handler = TextFieldHandler()
//
//manager.delegate = handler
//manager.didTextFieldChange()

//  MARK: Observer Design pattern


//let channel = YoutubeChannel()
//
//let abhi = Subscriber(name: "Abhishek")
//let ravi = Subscriber(name: "Ravi")
//
//channel.subscribe(abhi)
//channel.subscribe(ravi)
//
//channel.uploadVideo("New ranga...")

//  MARK: Factory Design pattern

//let razorPay = PaymentFactory.givePaymentProvider(of: .UPI)
//razorPay.makePayment(12)

struct User: Codable {
    var name: String
}

//  MARK: Builder Design pattern
let client = try NetworkClientBuilder()
    .setURL("")
    .setBody(User(name: "Abhishek"))
    .setHttpMethod(.GET)
    .setPathParam([""])
    .setQueryParam([:])
    .build()
