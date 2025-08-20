//
//  DetectDarkMode.swift
//  SwiftUIPractice
//
//  Created by ladans on 12/07/25.
//

import SwiftUI

struct DetectDarkMode: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        if colorScheme == .dark {
            Text("Welcome to Dark Mode!")
        } else {
            Text("Welcome to Light Mode!")
        }
    }
}

#Preview {
    DetectDarkMode()
}
