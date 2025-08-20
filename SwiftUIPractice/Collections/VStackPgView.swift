//
//  VStacks.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct VStackPgView: View {
    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 30) {
                VStack(alignment: .center) {
                    ForEach(Animal.allCases, id: \.self) { animal in
                        Text("Current animal is: \(animal.rawValue)")
                            .padding(10)
                            .background(.green)
                    }
                }
                
                VStack {
                    List(0..<100, id: \.self) { index in
                        Text("Item \(index)")
                    }
                }
            }
        }
    }
}

enum Animal: String, CaseIterable {
    case dog,
    cat,
    bird,
    snake,
    lizard,
    rabbit,
    turtle
}

#Preview {
    VStackPgView()
}
