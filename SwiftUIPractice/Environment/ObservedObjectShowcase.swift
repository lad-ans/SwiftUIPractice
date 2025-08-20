//
//  EnvironmentObjectShowcase.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

import SwiftUI

struct ObservedObjectShowcase: View {
    @StateObject var viewModel: EnvironmentViewModdel = EnvironmentViewModdel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color(#colorLiteral(red: 0.4392156899, green: 0.01176470611, blue: 0.1921568662, alpha: 1)), Color(#colorLiteral(red: 0.8078431487, green: 0.02745098062, blue: 0.3333333433, alpha: 1))]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing,
                )
                .ignoresSafeArea()
                
                List {
                    ForEach(viewModel.fruits, id: \.self) { fruit in
                        NavigationLink(value: Route.screen2(fruit)) {
                            Text(fruit)
                        }
                    }
                }
                .listRowBackground(Color.clear)
                .background(.clear)
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Start Screen")
            .navigationDestination(for: Route.self) { route in
                if case let .screen2(fruit) = route {
                    ObservedScreen2(fruit: fruit, viewModel: viewModel)
                }
                if case .screen3 = route {
                    ObservedScreen3(viewModel: viewModel)
                }
            }
        }
    }
}

struct ObservedScreen2: View {
    let fruit: String
    @ObservedObject var viewModel: EnvironmentViewModdel
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color(#colorLiteral(red: 0.1215686277, green: 0.01176470611, blue: 0.4235294163, alpha: 1)), Color(#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 1))]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing,
            )
            .ignoresSafeArea()
            
            List {
                NavigationLink(value: Route.screen3) {
                    Text("Selected: \(fruit)")
                }
            }
            .listRowBackground(Color.clear)
            .background(.clear)
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("Second Screen")
    }
}

struct ObservedScreen3: View {
    @ObservedObject var viewModel: EnvironmentViewModdel
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color(#colorLiteral(red: 0.7450980544, green: 0.1568627506, blue: 0.07450980693, alpha: 1)), Color(#colorLiteral(red: 0.9372549057, green: 0.3490196168, blue: 0.1921568662, alpha: 1))]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing,
            )
            .ignoresSafeArea()
            
            List {
                ForEach(viewModel.fruits, id: \.self) { fruit in
                    Text(fruit)
                }
            }
            .listRowBackground(Color.clear)
            .background(.clear)
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("Thirth Screen")
    }
}

#Preview {
    ObservedObjectShowcase()
}
