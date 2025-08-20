//
//  LazyVGrids.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct LazyVGridPgView: View {
    let columns = [GridItem(), GridItem(), GridItem()]
    
    var body: some View {
        ScrollView {
            LazyVGrid(
                columns: columns,
                alignment: .center,
                spacing: 30,
                pinnedViews: .sectionHeaders
            ) {
                
                Section {
                    ForEach(1..<50, id: \.self) { _ in
                        Circle()
                            .fill(Color.random)
                            .frame(width: 100, height: 100)
                    }
                } header: {
                    Text("Section 1")
                        .fontWeight(.black)
                        .font(.title)
                }
                
                Section {
                    ForEach(1..<20, id: \.self) { _ in
                        Circle()
                            .fill(Color.random)
                            .frame(width: 100, height: 100)
                    }
                } header: {
                    Text("Section 2")
                        .fontWeight(.black)
                        .font(.title)
                }
            }
        }
    }
}

extension Color {
    static var random: Color {
        Color(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
}

#Preview {
    LazyVGridPgView()
}
