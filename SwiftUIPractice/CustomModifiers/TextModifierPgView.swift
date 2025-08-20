//
//  TextModifierPbView.swift
//  SwiftUIPractice
//
//  Created by ladans on 17/07/25.
//

import SwiftUI

struct AwesomeText: ViewModifier {
    let color: Color?
    let bold: Bool
    let italic: Bool
    let fontSize: CGFloat
    
    func body(content: Content) -> some View {
        content
            .foregroundColor(color ?? .blue)
            .fontWeight(bold ? .bold : .regular)
            .font(.system(size: fontSize))
            .italic(italic)
    }
}

extension View {
    func awesomeText(
        color: Color?,
        bold: Bool,
        italic: Bool,
        fontSize: CGFloat,
    ) -> some View {
        modifier(
            AwesomeText(
                color: color,
                bold: bold,
                italic: italic,
                fontSize: fontSize,
            ),
        )
    }
}

struct TextModifierPgView: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .awesomeText(
                color: Color(#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 1)),
                bold: true,
                italic: true,
                fontSize: 45,
            )
    }
}

#Preview {
    TextModifierPgView()
}
