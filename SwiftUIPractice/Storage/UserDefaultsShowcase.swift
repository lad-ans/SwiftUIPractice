//
//  UserDefaultsShowcase.swift
//  SwiftUIPractice
//
//  Created by ladans on 14/07/25.
//

import SwiftUI

private let userDefaultsShowcaseKey: String = "user_defaults_showcase_key"

struct UserDefaultsShowcase: View {
    @State var currentUser: String?
    
    var body: some View {
        VStack(spacing: 30) {
            HStack {
                if currentUser != nil {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 50))
                        .frame(width: 70, height: 70)
                        .foregroundStyle(.white)
                        .background(.blue)
                        .clipShape(Circle())
                }
                
                UsernameTile(username: currentUser)
            }
            .frame(height: 70)
            
            SaveButton(username: $currentUser) { username in
                currentUser = username
                UserDefaults.standard.set(currentUser, forKey: userDefaultsShowcaseKey)
            }
        }
        .onAppear {
            currentUser = UserDefaults.standard.string(forKey: userDefaultsShowcaseKey)
        }
    }
}

#Preview {
    UserDefaultsShowcase()
}
