//
//  EqualSizeView.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct ExpandedPgView: View {
    var body: some View {
        GeometryReader { g in
            let total = g.size.width
            let totalFlex = 7
            
            HStack(spacing: .zero) {
                Rectangle()
                    .fill(Color.random)
                    .frame(width: total * (2 / CGFloat(totalFlex)), height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: .infinity, height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: .infinity, height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: .infinity, height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: .infinity, height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: .infinity, height: .infinity)
                Rectangle()
                    .fill(Color.random)
                    .frame(width: total * (3 / CGFloat(totalFlex)), height: .infinity)
            }
        }
    }
}

#Preview {
    ExpandedPgView()
}
