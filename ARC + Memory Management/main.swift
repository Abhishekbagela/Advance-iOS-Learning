//
//  main.swift
//  Learning
//
//  Created by Abhishek Bagela on 08/12/25.
//

import Foundation
import SwiftUI
import Combine

//MARK: Retain cycle

/*
 🏆 Rule of Thumb (used by senior iOS developers)

 - Use weak 95% of the time.

 - Use unowned ONLY when all of this is true:

 1.Two objects reference each other
 2.One guaranteed lifetime is longer
 3.Reference should not be optional
 4.Both objects deallocate together (parent-child)

 🧠 EZ MEMORY HACK:
 ❌ Unsure? → Use weak
 ✔️ Absolutely guaranteed? → Use unowned
 */


//class Order {
//    var id: String
//    var product: Product
//    
//    init(id: String, product: Product) {
//        self.id = id
//        self.product = product
//    }
//    
//    deinit {
//        print("deinit Order")
//    }
//}
//
//class Product {
//    var id: String
//    var name: String
//    weak var order: Order? //to break the retain cycle
//    
//    init(id: String, name: String) {
//        self.id = id
//        self.name = name
//    }
//    
//    deinit {
//        print("deinit Product")
//    }
//}

class Order {
    var id: String
    var product: Product
    
    init(id: String, product: Product) {
        self.id = id
        self.product = product
    }
    
//    deinit {
//        print("deinit Order")
//    }
}

class Product {
    var id: String
    var name: String
    weak var order: Order? //to break the retain cycle
    
    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
    
//    deinit {
//        print("deinit Product")
//    }
}

func testCycle() {
    let p = Product(id: "2", name: "iPhone")
    let p2 = p
    print("Product: id: \(p2.id), name: \(p2.name)")
    
    let o = Order(id: "1", product: p2)
    p.order = o
    print("Order id: \(o.id), product.id: \(o.product.id), product.name: \(o.product.name)")
}
 
//testCycle()
//_ = readLine()

//MARK: ARC - Automatic reference count


//MARK: - Closures & Capture list


struct NewViewModel {
    var closure: (Int) -> Int
    
    func printValue(value: Int) {
        print(closure(value))
    }
    
}

class ViewModel {
    
    var closure: (Int) -> Int // this closure is not optional
    
    init(closure: @escaping (Int) -> Int = { _ in 0 }) {
        self.closure = closure
    }
    
    deinit {
        print("deinit called")
    }
    
    func run() {
        // assigning
        closure = { num in // here it will not create a retain cycle, because closure not strongly reference to self
            return num
        }
        
//        if let closure = closure {
//            let output = closure(3)
//            print("output \(output)")
//        }
        
        // calling
    }
    
    func printValue(value: Int) {
//        guard let output = closure else { return }
//        print(output(value))
        print(self.closure(value))
    }
}


//var vm = NewViewModel(closure: { value in // default closure
//    return value
//})
//vm.run()
//vm.printValue(value: 2)

//var vm = ViewModel()
//vm.run()
//vm.printValue(value: 9)

//struct UserViewModel {
//
//    var name: String = ""
//    
//    mutating func updateName(_ name: String) {
//        self.name = name
//    }
//    
//}
//
//var userVM = UserViewModel()

//_ = PracticeMemoryManagement()


//var customer: Customer = Customer(name: "Vijay") // Strong reference count
//unowned var anotherCustomer: Customer = customer
//
//print("customer name:", customer.name ?? "customer name")
//print("anotherCustomer name:", anotherCustomer.name) // ?? "anotherCustomer name"

//customer = nil
//anotherCustomer = nil


//var customer: Customer? = Customer(name: "Vijay", menu: nil)
//var menu: Menu? = Menu(name: "Restaurant Menu", customer: nil)
//
//customer?.menu = menu
//menu?.customer = customer
//
//print("Menu:", menu?.name, "For Customer:", menu?.customer?.name ?? "")
//print("Customer:", customer?.name, " Menu:", customer?.menu?.name ?? "")

//customer = nil
//menu = nil

//let np = NamePrinter()
//np.userName.delegate?.printName(name: "Abhijith")

let manager = Manager()
let developer = Developer()
manager.delegate = developer

manager.addition()
