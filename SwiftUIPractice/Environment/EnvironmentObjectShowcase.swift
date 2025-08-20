//
//  EnvironmentObjectShowcase.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

import SwiftUI

struct EnvironmentObjectShowcase: View {
    @StateObject var viewModel: EnvironmentViewModdel = EnvironmentViewModdel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.fruits, id: \.self) { fruit in
                    NavigationLink(value: Route.screen2(fruit)) {
                        Text(fruit)
                    }
                }
            }
            .navigationTitle("Start Screen")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .screen2(let fruit):
                    Screen2(fruit: fruit)
                case .screen3:
                    Screen3()
                }
            }
        }
        .environmentObject(viewModel)
    }
}

struct Screen2: View {
    let fruit: String
    
    var body: some View {
        List {
            NavigationLink(value: Route.screen3) {
                Text("Selected: \(fruit)")
            }
        }
        .navigationTitle("Second Screen")
    }
}

struct Screen3: View {
    @EnvironmentObject var viewModel: EnvironmentViewModdel
    
    var body: some View {
        List {
            ForEach(viewModel.fruits, id: \.self) { fruit in
                Text(fruit)
            }
        }
        .navigationTitle("Thirth Screen")
    }
}

#Preview {
    EnvironmentObjectShowcase()
}
