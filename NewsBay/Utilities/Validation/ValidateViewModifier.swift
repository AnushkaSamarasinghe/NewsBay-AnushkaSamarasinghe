//
//  ValidateViewModifier.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import SwiftUI

struct Validate: ViewModifier {
    
    var text: String
    var text2: String?
    var validation: (String, String?) -> ValidationStatus
    
    @State var active = false
    @State var latestValidation: ValidationStatus = .standard
    
    func body(content: Content) -> some View {
        VStack(alignment: .leading) {
            content
                .onTapGesture {
                    active = true
                }
            Group {
                if active {
                    let validationResult = text.isEmpty ? .standard : validation(text, text2)
                    switch validationResult {
                    case .success:
                        AnyView(EmptyView())
                    case .failure(let message):
                        let text = Text(message)
                            .foregroundColor(Color.red)
                            .font(.caption)
                            .padding(.leading,16)
                        AnyView(text)
                    case .standard:
                        AnyView(EmptyView())
                    }
                }
            }
        }
    }
}

extension View {
    func validate(with text: String, text2: String? = nil, validation: @escaping (String, String?) -> ValidationStatus) -> some View {
        self.modifier(Validate(text: text, text2: text2, validation: validation))
    }
}

enum ValidationStatus: Equatable {
    case standard
    case success
    case failure(message: String)
    
    var isSuccess: Bool {
        if case .success = self {
            return true
        }
        return false
    }
}
