//
//  Pickers.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct PickerPgView: View {
    @State private var selected: Int = 1
    
    var body: some View {
        VStack(spacing: 30) {
            Picker(
                "Select a option",
                selection: $selected,
            ) {
                Text("Option 1").tag(1)
                Text("Option 2").tag(2)
                Text("Option 3").tag(3)
                Text("Option 4").tag(4)
            }
            
            Picker("Select a option", selection: $selected) {
                ForEach(1...10, id: \.self) { index in
                    Text("Option \(index)").tag(index)
                }
            }
        }
    }
}

#Preview {
    PickerPgView()
}
