//
//  FormValidationPgView.swift
//  SwiftUIPractice
//
//  Created by ladans on 19/07/25.
//

import SwiftUI

enum ValidationError: Error {
    case empty
    case alreadyTaken(String)
    case fewCharacters(Int)
}

extension ValidationError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .empty:
            return "This field is required"
        case .alreadyTaken(let value):
            return "Value \(value) is already taken"
        case .fewCharacters(let count):
            return "Should be at least \(count) characters"
        }
    }
}

private var taken: [String] {
    ["ladans", "swiftui", "apple"]
}

class InputValidator {
    func validate(_ input: String) throws {
        guard !input.isEmpty else { throw ValidationError.empty }
        guard input.count > 3 else { throw ValidationError.fewCharacters(3) }
        guard !taken.contains(input) else { throw ValidationError.alreadyTaken(input) }
    }
    
    func validateWithSpecificThrows(_ input: String) throws(ValidationError) {
        guard !input.isEmpty else { throw .empty }
        guard input.count > 3 else { throw .fewCharacters(3) }
        guard !taken.contains(input) else { throw .alreadyTaken(input) }
    }
}

struct FormValidationPgView: View {
    @State private var text = ""
    @State private var successMessage: String?
    @State private var errorMessage: String?
    
    let validator: InputValidator = InputValidator()
    
    var body: some View {
        VStack {
            TextField("Enter text", text: $text)
                .padding()
                .background(Color(.systemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .textInputAutocapitalization(.never)
            
            if let errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.footnote)
            } else if let successMessage {
                Text(successMessage)
                    .foregroundColor(.green)
                    .font(.footnote)
            }
            
            Button("Validate") {
                do throws(ValidationError) {
                    try validator.validateWithSpecificThrows(text)
                    self.errorMessage = nil
                    self.successMessage = "Success validation"
//                } catch let error as ValidationError {
                } catch {
                    self.errorMessage = error.localizedDescription
                }
            }
            .padding()
        }
        .padding()
    }
}

#Preview {
    FormValidationPgView()
}
