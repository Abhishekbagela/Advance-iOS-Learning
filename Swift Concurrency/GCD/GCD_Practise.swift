//
//  GCD_Practise.swift
//  DSA
//
//  Created by Abhishek Bagela on 20/03/26.
//

import Foundation

class GCDPractise {
    
    // Main Q
    func mainQ() {
        
        // main queue - main thread - used for UI work - do not block current thread - by default serial
        // runs in order FIFO
        DispatchQueue.main.async {
            print("main queue")
        }
        
        // Deadlock - calling main queue from queue - block the thread and do not release
//        DispatchQueue.main.sync {
//            print("deadlock")
//        }
    }
    
    // global Queue - Background thread -
    func globalQ() {
        
        // Used for long running task - runs in background - do not block current thread
        DispatchQueue.global().async {
            print("global async")
        }
        
        // block the current thread, runs in background,
        DispatchQueue.global().sync {
            print("global sync")
        }
        
        /**
            QOS USES -
         
                5. background - Background tasks have the lowest priority of all tasks. Assign this class to tasks or dispatch queues that you use to perform work while your app is running in the background.
         
                4. utility - Utility tasks have a lower priority than default, user-initiated, and user-interactive tasks, but a higher priority than background tasks. Assign this quality-of-service class to tasks that do not prevent the user from continuing to use your app. For example, you might assign this class to long-running tasks whose progress the user does not follow actively.
         
                3. default - Default tasks have a lower priority than user-initiated and user-interactive tasks, but a higher priority than utility and background tasks. Assign this class to tasks or queues that your app initiates or uses to perform active work on the user’s behalf.
         
                2. userInitiated - this is initiated by user like any button tap to submit a form or update profile
            
                1. userInteractive - User-interactive tasks have the highest priority on the system. Use this class for tasks or queues that interact with the user or actively update your app’s user interface. For example, use this for class for animations or for tracking events interactively.
         
                6. unspecified - When do not specify any qos then it will become the default one

         */
        
        DispatchQueue.global(qos: .unspecified).sync {
            print("global sync")
        }
        
        // Priority
        
        // 1. Highest -
        DispatchQueue.global(qos: .userInteractive).async {
            print("Highest qos .userInteractive")
        }
        
        // 2. High -
        DispatchQueue.global(qos: .userInitiated).async {
            print("High qos .userInitiated")
        }
        
        // 3. Medium -
        DispatchQueue.global(qos: .default).async {
            print("Medium qos .default")
        }
        
        // 4. Low -
        DispatchQueue.global(qos: .utility).async {
            print("Low qos .utility")
        }
        
        // 5. Lowest -
        DispatchQueue.global(qos: .background).async {
            print("Lowest qos .background")
        }
        
    }
    
    
}
