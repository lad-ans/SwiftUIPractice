//
//  Popovers.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct PopoverPgView: View {
    @State private var showingPopover = false
    
    var body: some View {
        Button("Open a popover") {
            showingPopover.toggle()
        }
        .popover(isPresented: $showingPopover) {
            PopoverView()
        }
    }
}

struct PopoverView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Button("Dismiss the popover") {
            dismiss()
        }
    }
}

#Preview {
    PopoverPgView()
}
