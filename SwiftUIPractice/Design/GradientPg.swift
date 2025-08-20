//
//  Gradients.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct GradientPg: View {
    let gradient = Gradient(
        stops: [
            .init(color: .purple, location: 0.3),
            .init(color: .pink, location: 0.7)
        ]
    )
    
    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    gradient: gradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing,
                )
//                AngularGradient(
//                    gradient: gradient,
//                    center: .center,
//                )
//                RadialGradient(
//                    gradient: gradient,
//                    center: .center,
//                    startRadius: 0,
//                    endRadius: 200
//                )
//                EllipticalGradient(
//                    gradient: gradient,
//                    center: .top
//                )
            )
            .shadow(radius: 10)
            .frame(width: 300, height: 300)
    }
}

#Preview {
    GradientPg()
}
