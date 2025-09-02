//
//  EmailField.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct EmailField: View {
    //MARK: - PROPERTIES
    @Binding var email: String
    @State var textFieldName: String = "Email Address"
    @State var textFieldColor: Color = .surfaceColor
    @State var textFieldWidth: CGFloat = 332
    @State var textFieldHeight: CGFloat = 48
    @State var cornerRadius:CGFloat = 8
    
    var body: some View {
        //MARK: - BODY
        TextField("", text: $email, prompt: Text(textFieldName))
            .padding(.horizontal, 16)
            .frame(maxWidth: textFieldWidth, maxHeight: textFieldHeight)
            .font(.lexendDeca(.light, size: 14))
            .foregroundStyle(Color.onSurfaceColor)
            .background(textFieldColor)
            .cornerRadius(cornerRadius)
            .overlay{
                if !email.isEmpty{
                    if !Validators().isValidEmailValidator(value: email).isSuccess {
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(Color.primary1Color, lineWidth: 1)
                            .frame(height: textFieldHeight)
                    }
                }
            }
        
            .keyboardType(.emailAddress)
            .autocorrectionDisabled(true)
            .textInputAutocapitalization(.never)
    }
}

#Preview {
    EmailField(email: .constant("test@email.com"))
}
