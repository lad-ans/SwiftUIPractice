//
//  Togglers.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct TogglerPgView: View {
    @State private var isOn = false
    
    var body: some View {
        VStack(spacing: 40) {
            Toggle(isOn ? "Turn off" : "Torn on", isOn: $isOn)
                .tint(.orange)
                .frame(width: 150)
            
            Toggle(isOn ? "Turn off" : "Torn on", isOn: $isOn)
                .toggleStyle(.button)
                .tint(.orange)
                .frame(width: 150)
        }
    }
}

#Preview {
    TogglerPgView()
}
