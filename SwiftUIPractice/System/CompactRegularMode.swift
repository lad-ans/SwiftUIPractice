//
//  CompactRegularMode.swift
//  SwiftUIPractice
//
//  Created by ladans on 12/07/25.
//

import SwiftUI

struct CompactRegularMode: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if horizontalSizeClass == .compact {
            Text("Compact size")
        } else if horizontalSizeClass == .regular {
            Text("Regular size")
        }
    }
}

#Preview {
    CompactRegularMode()
}
