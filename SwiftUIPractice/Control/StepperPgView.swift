//
//  Steppers.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct StepperPgView: View {
    @State private var step1: Int = 0
    @State private var step2: Int = 0
    
    var body: some View {
        VStack {
            Stepper(value: $step1, in: 0...100) {
                Text("Step: \(step1)")
            }
            .frame(width: 200)
            
            Stepper(
                "Step: \(step2)",
                onIncrement: step2 < 10 ? {
                    step2 += 1
                } : nil,
                onDecrement: step2 >= 1 ? {
                    step2 -= 1
                } : nil
            )
            .frame(width: 200)
        }
    }
}

#Preview {
    StepperPgView()
}
