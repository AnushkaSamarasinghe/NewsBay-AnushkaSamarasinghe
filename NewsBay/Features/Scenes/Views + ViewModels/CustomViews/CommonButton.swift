//
//  CommonButton.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct CommonButton: View {
    //MARK: - PROPERTIES
    let title: String
    @State var fontSize:CGFloat = 16
    @State var buttonColor: Color = .primary1Color
    @State var buttonWidth: CGFloat = 332
    @State var buttonHeight: CGFloat = 45
    @State var cornerRadius:CGFloat = 100
    let action: (() -> Void)?
    
    var body: some View {
        //MARK: - BODY
        VStack {
            Button {
                action?()
            } label: {
                Text(title)
                    .font(.lexendDeca(.bold, size: 16))
                    .foregroundStyle(.white)
                    .frame(maxWidth: buttonWidth, maxHeight: buttonHeight)
                    .background(
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .fill(buttonColor)
                    )
            } //:Button
        } //:VStack
    }
}

#Preview {
    CommonButton(title: "Login", action: {})
}
