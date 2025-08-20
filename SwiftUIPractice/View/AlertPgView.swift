//
//  Alerts.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct AlertPgView: View {
    @State private var showAlert = false
    
    func toggle() {
        showAlert.toggle()
    }
    
    var body: some View {
        Button("Show alert", action: toggle)
            .alert("Alert title", isPresented: $showAlert) {
                Button("Button 1", action: {})
                Button("Button 2", role: .destructive, action: {})
                Button("Button 3", role: .cancel, action: {})
            } message: {
                Text("Alert subtitle")
            }
    }
}

#Preview {
    AlertPgView()
}
