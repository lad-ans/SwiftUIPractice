//
//  LabelView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct LabelPgView: View {
    var body: some View {
        VStack(spacing: 30) {
            Label("Algum texto", systemImage: "person.fill")
            
            Label {
                Text("Good boy")
            } icon: {
                Image(systemName: "person.fill")
                    .foregroundStyle(.white)
                    .padding(6)
                    .background(.gray)
                    .clipShape(Circle())
            }
        }
    }
}

#Preview {
    LabelPgView()
}
