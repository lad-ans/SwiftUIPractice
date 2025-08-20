//
//  CustomModifierPbView.swift
//  SwiftUIPractice
//
//  Created by ladans on 17/07/25.
//

import SwiftUI

struct ElevatedButton: ViewModifier {
    let backgroundColor: Color?
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: 18, weight: .bold))
            .foregroundStyle(.white)
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .background(backgroundColor ?? .blue)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(color: (backgroundColor ?? .blue).opacity(0.3), radius: 8)
    }
}

extension View {
    func elevatedButton(color backgroundColor: Color?) -> some View {
        modifier(ElevatedButton(backgroundColor: backgroundColor))
    }
}

struct CustomModifierPbView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Custom button")
                .elevatedButton(color: .black)
            
            Text("Custom button")
                .elevatedButton(color: .orange)
            
            Text("Custom button")
                .elevatedButton(color: .blue)
        }
        .padding(20)
    }
}

#Preview {
    CustomModifierPbView()
}
