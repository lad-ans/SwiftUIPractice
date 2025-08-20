//
//  DetectLanguage.swift
//  SwiftUIPractice
//
//  Created by ladans on 12/07/25.
//

import SwiftUI

struct DetectLanguage: View {
    let locale: Locale = .current
    let prefLang: String? = Bundle.main.preferredLocalizations[0]
    
    var body: some View {
        VStack(spacing: 40) {
            switch locale {
                case .init(identifier: "en"):
                    Text("English text")
                case .init(identifier: "pt-MZ"):
                    Text("Texto em português")
                default:
                    Text("default text")
            }
            
            Divider()
            
            switch prefLang {
                case "en":
                    Text("English text")
                case "pt-MZ":
                    Text("Texto em português")
                default:
                    Text("default text")
            }
        }
    }
}

#Preview {
    DetectLanguage()
}
