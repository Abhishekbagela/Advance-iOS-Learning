//
//  PreferenceKeyBootcamp.swift
//  SwiftUIApp
//
//  Created by Abhishek Bagela on 26/04/26.
//

import SwiftUI

struct HeightPreferenceKey: PreferenceKey {
    typealias Value = CGFloat
    
    static var defaultValue: Value = 0
    
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value = max(value, nextValue())
    }
    
}

struct TabView: View {
    let height: CGFloat
    
    var body: some View {
        Color.blue
            .frame(height: height)
            .preference(key: HeightPreferenceKey.self, value: height)
    }
}

struct PreferenceKeyBootcamp: View {
    @State private var tabBarHeight: CGFloat = 0
    
    var body: some View {
        VStack {
            Spacer()
            
            HStack {
                TabView(height: 100)
                TabView(height: 150)
                TabView(height: 200)
            }
            .onPreferenceChange(HeightPreferenceKey.self) { value in
                tabBarHeight = value
            }
            
            Spacer()
            
            Text("Max height: \(tabBarHeight)")
            
            Spacer()
        }
    }
}

#Preview {
    PreferenceKeyBootcamp()
}






