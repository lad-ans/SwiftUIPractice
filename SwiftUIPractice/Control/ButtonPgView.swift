//
//  Buttons.swift
//  SwiftUIPractice
//
//  Created by ladans on 04/07/25.
//

import SwiftUI

struct ButtonPgView: View {
    var body: some View {
        ZStack {
            Color.black
            
            VStack(spacing: 30) {
                Button(action: { print("You've clicked!") }) {
                    Label("Bordered", systemImage: "person.crop.circle")
                        .frame(width: UIScreen.main.bounds.width - 100)
                }
                .foregroundStyle(.blue)
                .buttonStyle(.bordered)
                .tint(.gray)
                .fontWeight(.semibold)
                .controlSize(.extraLarge)
                .padding(.horizontal, 20)
                
                Button(action: { print("You've clicked!") }) {
                    Label("Plain", systemImage: "person.crop.circle")
                }
                .foregroundStyle(.blue)
                .buttonStyle(.plain)
                .tint(.gray)
                .fontWeight(.semibold)
                .controlSize(.regular)
                
                Button(action: { print("You've clicked!") }) {
                    Label("Glass", systemImage: "person.crop.circle")
                }
                .foregroundStyle(.blue)
                .buttonStyle(.glass)
                .tint(.gray)
                .fontWeight(.semibold)
                .controlSize(.regular)
                
                Button(action: { print("You've clicked!") }) {
                    Label("Borderless", systemImage: "person.crop.circle")
                }
                .foregroundStyle(.blue)
                .buttonStyle(.borderless)
                .tint(.gray)
                .fontWeight(.semibold)
                .controlSize(.extraLarge)
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ButtonPgView()
}
