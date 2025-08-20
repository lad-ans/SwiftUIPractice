//
//  DividerView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct DividerPgView: View {
    var body: some View {
        VStack(spacing: 20) {
            VStack {
                Text("Primeiro texto")
                
                Divider()
                    .background(Color.blue)
                    .frame(width: 300)
                
                Text("Primeiro texto")
            }
            
            HStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.blue)
                    .frame(width: 30, height: 60)
                
                Divider()
                    .background(Color.blue)
                    .frame(height: 300)
                
                RoundedRectangle(cornerRadius: 8)
                    .fill(.blue)
                    .frame(width: 30, height: 60)
            }
        }
    }
}

#Preview {
    DividerPgView()
}
