//
//  PasswordField.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//


import SwiftUI

struct PasswordField: View {
    //MARK: - PROPERTIES
    @Binding var password: String
    @State var textFieldName: String = "Password"
    @State var isShowPassword: Bool = false
    @State var textFieldColor: Color = .surfaceColor
    @State var textFieldWidth: CGFloat = 332
    @State var textFieldHeight: CGFloat = 48
    @State var cornerRadius:CGFloat = 8
    
    var body: some View {
        //MARK: - BODY
        HStack {
            if isShowPassword {
                TextField("", text: $password, prompt: Text(textFieldName))
            } else {
                SecureField("", text: $password, prompt: Text(textFieldName))
            }
            
            //Mark: Password Visible Button
            Button(action: {
                isShowPassword.toggle()
            }, label: {
                if isShowPassword {
                    Image(systemName: "eye.slash")
                } else {
                    Image(systemName: "eye")
                }
            })//: Button
            .foregroundStyle(Color.secondaryColor)
        }//: HStack
        .padding(.horizontal, 16)
        .frame(maxWidth: textFieldWidth, maxHeight: textFieldHeight)
        .font(.lexendDeca(.light, size: 14))
        .foregroundStyle(Color.onSurfaceColor)
        .background(textFieldColor)
        .cornerRadius(cornerRadius)
        .overlay{
            if !password.isEmpty{
                if !Validators().isValidEmailValidator(value: password).isSuccess {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(Color.primary1Color, lineWidth: 1)
                        .frame(height: textFieldHeight)
                }
            }
        }
        
        .autocorrectionDisabled(true)
        .textInputAutocapitalization(.never)
    }
}

#Preview {
    PasswordField(password: .constant("test"))
}
