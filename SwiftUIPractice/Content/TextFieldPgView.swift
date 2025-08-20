//
//  TextFieldView.swift
//  SwiftUIPractice
//
//  Created by ladans on 03/07/25.
//

import SwiftUI

struct TextFieldPgView: View {
    @State private var text = ""
    @FocusState private var isFocused: Bool
    @State private var isAlertPresented: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            ZStack {
                if !text.isEmpty {
                    Text("Você digitou: \(text)")
                        .font(.system(size: 18))
                        .foregroundColor(.gray)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(height: 30)
            
            TextField("Pesquisar", text: $text)
                .padding(10)
                .font(.system(size: 22))
                .background(Color.gray.opacity(0.2))
                .textFieldStyle(.plain)
                .submitLabel(.search)
                .keyboardType(.webSearch)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            isFocused ? .blue : .gray,
                            lineWidth:
                                isFocused ? 2 : 1
                        )
                )
                .padding()
                .onChange(of: text) { oldValue, newValue in
                    
                }
                .onSubmit {
                    isAlertPresented = !isAlertPresented
                }
                .focused($isFocused)
                .alert(
                    "Você digitou:",
                    isPresented: $isAlertPresented,
                ) {
                    
                } message: {
                    Text(text)
                }
        }
    }
}

#Preview {
    TextFieldPgView()
}
