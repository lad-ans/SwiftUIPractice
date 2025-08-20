//
//  ZStacks.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct ZStackPgView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(.green)
                .frame(width: 300, height: 300)
            
            RoundedRectangle(cornerRadius: 10)
                .fill(.blue)
                .frame(width: 200, height: 200)
                .offset(x: 0, y: 150)
                .shadow(radius: 10)
            
            Circle()
                .fill(.yellow)
                .frame(width: 200, height: 200)
                .offset(x: 0, y: -150)
                .shadow(radius: 10)
        }
//        .clipped()
    }
}

#Preview {
    ZStackPgView()
}
