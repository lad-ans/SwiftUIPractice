//
//  NavigationBars.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct NavigationStackPg: View {
    var body: some View {
        NavigationStack {
            NavigationLink(destination: ChildView()) {
                Text("Go to child view")
            }
            .navigationTitle("Parent")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Image(systemName: "person.crop.circle")
                }
                
                ToolbarItem {
                    Button("Button") {}
                }
            }
        }
    }
}

struct ChildView: View {
    var body: some View {
        Text("Welcome in the child view.")
            .navigationTitle("Child")
    }
}

#Preview {
    NavigationStackPg()
}
