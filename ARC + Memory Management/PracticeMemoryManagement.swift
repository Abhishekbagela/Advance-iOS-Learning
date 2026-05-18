//
//  PracticeMemoryManagement.swift
//  Advance iOS Learning
//
//  Created by Abhishek Bagela on 02/05/26.
//

import Foundation

class Menu {
    let name: String
    weak var customer: Customer?
    
    init(name: String, customer: Customer?) {
        self.name = name
        self.customer = customer
    }
    
    deinit {
        print("Menu deinit")
    }
}

class Customer {
    let name: String
    var menu: Menu?
    
    init(name: String, menu: Menu?) {
        self.name = name
        self.menu = menu
    }
    
    deinit {
        print("Customer deinit")
    }
}

class NameViewModel {
    
    var name: String = "Joe`s"
    var completion: (()->Void)?
    
    func myName() {
        completion = { [weak self] in
            guard let self else { return }
            print("My name is:", self.name)
        }
    }
    
}


class PracticeMemoryManagement {
    
    init() {
//        var customer: Customer? = Customer(name: "Vijay", menu: nil)
//        var menu: Menu? = Menu(name: "Restaurant Menu", customer: nil)
//        
//        customer?.menu = menu
//        menu?.customer = customer
//        
//        print("Menu:", menu?.name, "For Customer:", menu?.customer?.name ?? "")
//        print("Customer:", customer?.name, " Menu:", customer?.menu?.name ?? "")
        
//        customer = nil
//        menu = nil
        
        // --------------------
        
        let vm = NameViewModel()
        vm.myName()
        vm.completion?()
    }
    
}

