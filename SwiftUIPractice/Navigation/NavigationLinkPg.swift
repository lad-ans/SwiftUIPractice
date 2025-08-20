//
//  NavigationBars.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct NavigationLinkPg: View {
    var body: some View {
        VStack(spacing: 30) {
            NavigationStack {
                NavigationLink(destination: ChildView1()) {
                    Text("Go to child view")
                }
            }
            
            NavigationStack {
                List {
                    NavigationLink(value: "John") {
                        Label("John", systemImage: "person")
                    }
                    // Another navigationLink
                    NavigationLink(value: "Paul") {
                        Label("Paul", systemImage: "person")
                    }
                    // Another navigationLink
                    NavigationLink(value: "Steve") {
                        Label("Steve", systemImage: "person")
                    }
                }
                .navigationDestination(for: String.self) { contact in
                    ContactDetail(contact: contact)
                }
            }
        }
    }
}

struct ChildView1: View {
    var body: some View {
        Text("Welcome in the child view.")
            .navigationTitle("Screen2")
    }
}

struct ContactDetail: View {
    let contact: String
    
    var body: some View {
        Text("Welcome to contact detail.")
            .navigationTitle(contact)
    }
}

#Preview {
    NavigationLinkPg()
}
