//
//  TabViews.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct TabViewPgView: View {
    @State private var selectedTab = 1
    
        var body: some View {
            
        TabView(selection: $selectedTab) {
            Text("Home Screen")
                .tabItem {
                    Label("Home", systemImage : "house")
                }
                .tag(1)
            
            Text("Profile Screen")
                .tabItem {
                    Label("Profile", systemImage : "person")
                }
                .tag(2)
            
            Text("Notification Screen")
                .tabItem {
                    Label(
                        "Notification",
                        systemImage : "bell"
                    )
                }
                .tag(3)
        }
    }
}

#Preview {
    TabViewPgView()
}
