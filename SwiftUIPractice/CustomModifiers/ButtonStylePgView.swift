//
//  ButtonStylePgView.swift
//  SwiftUIPractice
//
//  Created by ladans on 17/07/25.
//

import SwiftUI

struct ElevatedButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
    }
}

extension View {
    func withElevatedButtonStyle() -> some View {
        buttonStyle(ElevatedButtonStyle())
    }
}

struct ButtonStylePgView: View {
    var body: some View {
        Button {
            
        } label: {
            Text("Click me")
                .elevatedButton(color: .pink)
        }
        .withElevatedButtonStyle()
        .padding(20)
    }
}

#Preview {
    ButtonStylePgView()
}
