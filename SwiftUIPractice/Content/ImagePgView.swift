//
//  ImageView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct ImagePgView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(.sample)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: UIScreen.main.bounds.width, height: 300)
                .background(Color.gray)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .clipped()
            
            Image(systemName: "battery.100.bolt")
                .resizable()
                .symbolRenderingMode(.palette)
                .foregroundStyle(.green, .blue)
                .aspectRatio(contentMode: .fit)
                .frame(width: 300)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .clipped()
        }
    }
}

#Preview {
    ImagePgView()
}
