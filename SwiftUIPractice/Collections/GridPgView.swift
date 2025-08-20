//
//  Grids.swift
//  SwiftUIPractice
//
//  Created by ladans on 06/07/25.
//

import SwiftUI

struct GridPgView: View {
    var body: some View {
        ScrollView {
            Grid(
                alignment: Alignment.top,
                horizontalSpacing: 10,
                verticalSpacing: 10
            ) {
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
                
                Divider()
                    .gridCellUnsizedAxes(.horizontal)
                
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
                
                Divider()
                    .gridCellUnsizedAxes(.horizontal)
                
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
                GreenGridRow()
            }
            .frame(maxWidth: UIScreen.main.bounds.width)
        }
    }
}

struct GreenCard: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .fill(.green)
            .frame(width: 60, height: 60)
    }
}

struct GreenGridRow: View {
    var body: some View {
        GridRow {
            GreenCard()
            GreenCard()
            GreenCard()
            GreenCard()
            GreenCard()
        }
    }
}

#Preview {
    GridPgView()
}
