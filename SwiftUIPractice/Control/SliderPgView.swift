//
//  Sliders.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct SliderPgView: View {
    @State private var value1: Double = 0.0
    @State private var value2: Double = 0.0
    
    var body: some View {
        VStack(spacing: 30) {
            Slider(
                value: $value1,
                in: 0...100,
                step: 10,
                minimumValueLabel: Text("0"),
                maximumValueLabel: Text("100"),
                label: {
                    Text("Stepper")
                }
            )
            
            Slider(
                value: $value2,
                in: 0...10,
                step: 10,
                minimumValueLabel: Image(systemName: "speaker.fill"),
                maximumValueLabel: Image(systemName: "speaker.wave.3.fill"),
                label: {
                    
                }
            )
        }
        .frame(maxWidth: 300)
    }
}

#Preview {
    SliderPgView()
}
