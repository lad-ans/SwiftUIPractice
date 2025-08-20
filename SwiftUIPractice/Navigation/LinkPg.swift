//
//  Linkd.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct LinkPg: View {
    var body: some View {
        Link(
            "Librenode on App Store",
            destination: URL(string: "https://google.com")!,
        )
    }
}

#Preview {
    LinkPg()
}
