//
//  UsernameTile.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

import SwiftUI

struct UsernameTile: View {
    let username: String?
    
    var body: some View {
        Text(username ?? "No user yet")
            .foregroundStyle(username != nil ? .blue : .black)
            .font(.title)
            .fontWeight(.bold)
    }
}

#Preview {
    UsernameTile(username: "Jhon Doe")
}
