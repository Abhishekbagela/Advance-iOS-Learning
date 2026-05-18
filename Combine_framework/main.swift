//
//  main.swift
//  Combine_framework
//
//  Created by Abhishek Bagela on 05/04/26.
//

import Foundation
import Combine


class CombinePractise {
    
//    var cancellable = Set<AnyCancellable>()
    
    // Publishers
    // Subscribers
    // Operator
    // Subjects
    
    
    // 1: Publishers
    
//    var array = [1,2,3,4,5] //Sequence publisher
    
//    var array = CurrentValueSubject<[Int], Never>([1,2,3,4,5])
//    var subject = PassthroughSubject<[Int], Never>() //[1,2,3,4,5]
//    var array = [1,2,3,4,5]
//    
//    init() {
//        array.publisher
////            .map { value in
////                value * 2
////            }
//            .sink { value in
//                print(value)
//            }
//            .store(in: &cancellable)
        
//        array.sink { array in
//            print(array)
//        }
//        .store(in: &cancellable)
        
//        subject
//            .sink { array in
//                print(array)
//            }
//            .store(in: &cancellable)
        
//        subscriber.send(array) // initial value for PassthroughSubject
    }
    
    // array publisher
//    func publisherDemo() {
//        array.publisher
////            .map { value in
////                value * 2
////            }
//            .sink { value in
//                print(value)
//            }
//            .store(in: &cancellable)
//    }
    
//    func addIntoArray(_ num: Int) {
//        var arrayValues = array.value
//        arrayValues.append(num)
//        array.send(arrayValues)

//        var arrayValues = array.values
//        arrayValues.
//        arrayValues.send([1])

//        array.append(num)
//        subject.send(array)
//    }
//}

//let queue = DispatchQueue(label: "serial.queue")
//
//queue.sync {
    
//    let p = CombinePractise()

    //Thread.sleep(forTimeInterval: 1)
    //p.publisherDemo()
//    p.addIntoArray(44)
//    p.addIntoArray(45)

//    Thread.sleep(forTimeInterval: 2)
//}

//p.subject
//    .sink { array in
//        print("from new subscriber: \(array)")
//    }
//    .store(in: &p.cancellable)
//
//p.addIntoArray(60)

//let subject = PassthroughSubject<Int, Never>()
//let subject = CurrentValueSubject<String, Never>("")
//let subjectInt = CurrentValueSubject<Int, Never>(0)
//
//var cancellable = Set<AnyCancellable>()

//subject.merge(with: subjectInt) //can not merge different data type publishers
//    .compactMap({ v in
//        String(v)
//    })
//    .sink { v in
//        print(v)
//    }
//    .store(in: &cancellable)

//subject.combineLatest(subjectInt)
//    .sink { v1, v2 in
//        print(v1, v2)
//        print("-----------------")
//    }
//    .store(in: &cancellable)

//subject
//    .map { value in
//        value * 20
//    }
//    .compactMap({ v in
//        Int(v)
//    })
//    .flatMap { name in
//        
//    }
//    .sink { value in
//        print(value)
//    }
//    .store(in: &cancellable)

//subject.send("One")
//subject.send("Two")
//subject.send("Three")

//subjectInt.send(1)
//subjectInt.send(2)
//subjectInt.send(3)

//subject
//    .sink { value in
//        print("Second: \(value)")
//    }
//    .store(in: &cancellable)
//
//subject.send(33)

//let publisher = TimerPublisher(interval: 1.0)
//let subscriber = PriceSubscriber()
//publisher.subscribe(subscriber)

//var cancellable = Set<AnyCancellable>()
//
//var ps = PriceService()
//ps.pricePublisher
//    .sink { _ in
//        
//    } receiveValue: { price in
//        print("1 Price: \(price)")
//    }
//    .store(in: &cancellable)
//
//
//ps.pricePublisher
//    .sink { _ in
//        
//    } receiveValue: { price in
//        print("2 Price: \(price)")
//    }
//    .store(in: &cancellable)
//
//
//
//
//ps.didReceivePrice(11)

//ps.didFail()

//var cancellable = Set<AnyCancellable>()
//
//let pub1 = PassthroughSubject<Int, Never>()
//let pub2 = PassthroughSubject<Int, Never>()
//let pub3 = PassthroughSubject<String, Never>()
//
//pub1
//    .sink { first in
//        print("first: \(first)")
//    }
//    .store(in: &cancellable)
//
//pub2
//    .sink { second in
//        print("second: \(second)")
//    }
//    .store(in: &cancellable)
//
//pub3
//    .sink { third in
//        print("third: \(third)")
//    }
//    .store(in: &cancellable)


//Publishers.Merge(pub1, pub2)
//    .sink { value in
//        print("merged: \(value)")
//    }
//    .store(in: &cancellable)

//Publishers.CombineLatest(pub1, pub2)
//Publishers.CombineLatest(pub1, pub3)
//    .sink { num, str in
//        print("num: \(num), str: \(str)")
//    }
//    .store(in: &cancellable)

//Publishers.Zip(pub1, pub2)
//Publishers.Zip(pub1, pub2)
//    .sink { value in
//        print("Zip: \(value)")
//    }
//    .store(in: &cancellable)
//
//pub1.send(1)
//pub2.send(12)
//pub3.send("Abhi")

var cancellable: Set<AnyCancellable> = []

//var name = Just("Abhishek")
//
//name.sink { failure in
//    print("failure: \(failure)")
//} receiveValue: { output in
//    print("output: \(output)")
//}
//.store(in: &cancellable)

//name = Just("Abhi")
//name = Just("Abhi")
//name = Just("Abhi")
//name = Just("Abhi")


//
//var age = PassthroughSubject<Int, Never>()
//
//// it is a old subscriber so it will have old and new as well
//age.sink { error in
//    print("error: \(error)")
//} receiveValue: { output in
//    print("output: \(output)")
//}
//.store(in: &cancellable)
//
//age.send(29)
//
//// it is a new subscriber so it won't old value
//age.sink { error in
//    print("error: \(error)")
//} receiveValue: { output in
//    print("output: \(output)")
//}
//.store(in: &cancellable)
//
//age.send(30)

var surname = CurrentValueSubject<String, Never>("Vishwakarma")

surname.sink { error in
    print("error: \(error)")
} receiveValue: { output in
    print("first: output: \(output)")
}
.store(in: &cancellable)

surname.send("Bagela")

surname.sink { error in
    print("error: \(error)")
} receiveValue: { output in
    print("second: output: \(output)")
}
.store(in: &cancellable)

surname.send("Vish")

surname.sink { error in
    print("error: \(error)")
} receiveValue: { output in
    print("thirt: output: \(output)")
}
.store(in: &cancellable)


