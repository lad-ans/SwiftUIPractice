//
//  ShapeView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct ShapePgView: View {
    var body: some View {
        ScrollView {
            VStack(
                spacing: 20
            ) {
                Rectangle()
                    .fill(.yellow)
                    .stroke(.indigo, lineWidth: 10)
                    .frame(width: 200, height: 200)
                
                RoundedRectangle(cornerRadius: 6)
                    .fill(.yellow)
                    .stroke(.indigo, lineWidth: 10)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .fill(.yellow)
                    .stroke(.indigo, lineWidth: 10)
                    .frame(width: 200, height: 200)
                
                Ellipse()
                    .fill(.yellow)
                    .stroke(.indigo, lineWidth: 10)
                    .frame(height: 200)
                
                Capsule()
                    .fill(.yellow)
                    .stroke(.indigo, lineWidth: 10)
                    .frame(height: 200)
            }
            .padding()
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    ShapePgView()
}
