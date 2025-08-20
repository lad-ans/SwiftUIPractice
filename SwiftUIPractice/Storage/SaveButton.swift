//
//  SaveButton.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

import SwiftUI

struct SaveButton: View {
    @Binding var username: String?
    let action: (String?) -> Void
    
    var body: some View {
        Button {
            username = username != nil ? nil : "ladans.io"
            action(username)
        } label: {
            Label(
                username != nil ? "Unset User" : "Set User",
                systemImage: username != nil
                    ? "person.fill.badge.minus"
                    : "person.fill.badge.plus",
            )
        }
        .buttonStyle(.bordered)
    }
}

struct PreviewWrapper: View {
    @State var previewUsername: String? = "ladans.io"
    
    var body: some View {
        SaveButton(username: $previewUsername) { _ in }
    }
}

#Preview {
    PreviewWrapper()
}
