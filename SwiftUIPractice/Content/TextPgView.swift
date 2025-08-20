//
//  TextView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct TextPgView: View {
    let usernames = [
        User(id: 0, name: "Fifi"),
        User(id: 1, name: "Ladans")
    ].map { user in
        user.name
    }
    
    var body: some View {
        VStack(spacing: 30) {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                .font(.system(size: 22, design: .rounded))
                .fontWeight(.bold)
                .multilineTextAlignment(.leading)
                .lineLimit(1)
                .underline(true)
                .foregroundColor(Color(uiColor: .magenta))
                .padding(.horizontal, 20)
            
            VStack {
                ForEach(usernames, id: \.self) { username in
                    Text(username)
                        .font(.system(size: 22, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundStyle(.blue)
                }
            }
        }
    }
}

struct User {
    let id: Int
    let name: String
}

#Preview {
    TextPgView()
}
