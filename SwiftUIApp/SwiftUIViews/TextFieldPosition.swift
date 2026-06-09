//
//  TextFieldPosition.swift
//  SwiftUIApp
//
//  Created by Abhishek Bagela on 31/05/26.
//

import SwiftUI

struct TextFieldPosition: View {
    @State var name: String = ""
    @State var email: String = ""
    
    var body: some View {
        HStack {
            TextField("name", text: $name)
//                .layoutPriority(1)
//            ScrollView(.horizontal) {
                TextField("email", text: $email)
//            }
//                .lineLimit(4)
                .frame(maxWidth: .infinity)
//                .layoutPriority(1)
//                .frame(minWidth: 1000)
        }
        .padding(5)
    }
}

#Preview {
    TextFieldPosition(name: "sdadasdsdsdsdsdsdsdsdsdsdsdsdsdsddddasdsdsdsdsd", email: "sdadasdsdsdsdsdsdsdsdsdsdsdsdsdsddddasdsdsdsdsd")
}
