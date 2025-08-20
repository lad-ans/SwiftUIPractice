//
//  DetectDevice.swift
//  SwiftUIPractice
//
//  Created by ladans on 12/07/25.
//

import SwiftUI

struct DetectDevice: View {
    let idiom: UIUserInterfaceIdiom = UIDevice.current.userInterfaceIdiom
    
    var body: some View {
        if idiom == .phone {
            Text("Wellcome to iPhone")
        }
        
        if idiom == .pad {
            Text("Wellcome to iPad")
        }
        
        if idiom == .mac {
            Text("Wellcome to Mac")
        }
    }
}

#Preview {
    DetectDevice()
}
