//
//  EnvironmentViewModdel.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

internal import Combine

class EnvironmentViewModdel: ObservableObject {
    @Published var fruits: [String] = []
    
    init() {
        getFruits()
    }
    
    func getFruits() {
        fruits.append(contentsOf: ["Apple", "Banana", "Orange"])
    }
}
