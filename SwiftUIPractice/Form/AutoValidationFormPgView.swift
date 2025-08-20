//
//  TypingFormValidation.swift
//  SwiftUIPractice
//
//  Created by ladans on 24/07/25.
//

import SwiftUI

enum ValidationErr: Error {
    case empty
    case short
    case invalid(Int)
}

extension ValidationErr: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .empty:
            return "Field is empty"
        case .short:
            return "Field is too short"
        case .invalid(let char):
            return "Invalid character: \(char)"
        }
    }
}

class TypingFormValidation {
    func validate(_ text: String) throws(ValidationErr) {
        guard !text.isEmpty else {
            throw .empty
        }
        
        guard text.count >= 3 else {
            throw .short
        }
        
        guard !text.contains(where: { e in e.isNumber }) else {
            throw .invalid(Int(String(text.first(where: { e in e.isNumber })!))!)
        }
    }
}

struct AutoValidationFormPgView: View {
    @State var text: String = ""
    @State var errorText: String?
    @State var successText: String?
    
    let instance = TypingFormValidation()
    
    private func validate(_ value: String) {
        do {
            try instance.validate(value)
            successText = "Valid!"
            errorText = nil
        } catch {
            successText = nil
            errorText = error.localizedDescription
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                TextField("Type something...", text: $text)
                    .padding()
                    .textInputAutocapitalization(.never)
                    .background(Color(.systemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(
                                errorText != nil
                                ? .red : successText != nil
                                ? .green
                                : .clear,
                                lineWidth: 1,
                            ),
                    )
                    .frame(maxWidth: .infinity)
                    .onChange(of: text) {
                        validate(text)
                    }
                
                if let errorText {
                    Text(errorText)
                        .foregroundStyle(.red)
                } else if let successText {
                    Text(successText)
                        .foregroundStyle(.green)
                }
                
            }
            .padding()
            .navigationTitle("Autovalidation Form")
        }
    }
}

#Preview {
    AutoValidationFormPgView()
}
