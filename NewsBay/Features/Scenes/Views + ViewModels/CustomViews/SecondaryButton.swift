//
//  SecondaryButton.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct SecondaryButton: View {
    //MARK: - PROPERTIES
    let title: String
    @State var buttonColor: Color = .white
    @State var fontSize:CGFloat = 16
    @State var imageWidth: CGFloat = 20
    @State var imageHeight: CGFloat = 20
    @State var buttonWidth: CGFloat = 332
    @State var buttonHeight: CGFloat = 48
    @State var cornerRadius:CGFloat = 100
    let action: (() -> Void)?
    
    var body: some View {
        //MARK: - BODY
        VStack {
            Button {
                action?()
            } label: {
                HStack(spacing: 12) {
                    Image(.googleIcon)
                        .resizable()
                        .frame(width: imageWidth, height: imageHeight)
                    
                    Text(title)
                        .font(.lexendDeca(.medium, size: 14))
                        .foregroundStyle(Color.secondaryColor)
                } //:HStack
                .frame(maxWidth: buttonWidth, maxHeight: buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(buttonColor)
                        .stroke(Color.lineColor, lineWidth: 1)
                )
            } //:Button
        } //:VStack
    }
}

#Preview {
    SecondaryButton(title: "Login with Google", action: {})
}
