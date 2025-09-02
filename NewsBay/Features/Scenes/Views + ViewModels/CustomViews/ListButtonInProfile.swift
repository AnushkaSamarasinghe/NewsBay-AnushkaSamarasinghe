//
//  ListButtonInProfile.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct ListButtonInProfile: View {
    //MARK: - PROPERTIES
    @State var buttonTitle: String
    @State var buttonImage: String
    @State var buttonForgroundColor: Color = .onSurfaceColor
    @State var buttonWidth: CGFloat = 332
    @State var buttonHeight: CGFloat = 48
    var action: (() -> ())?
    
    var body: some View {
        //MARK: - BODY
        Button {
            action?()
        } label: {
            HStack(spacing: 10) {
                Image(buttonImage)
                    .renderingMode(.template)
                    .frame(width: 20, height: 20)
                    .foregroundStyle(buttonForgroundColor)
                
                Text(buttonTitle)
                    .font(.lexendDeca(.light, size: 14))
                    .foregroundStyle(buttonForgroundColor)
                
                Spacer()
            }//: HStack
            .padding(.horizontal, 16)
            .frame(maxHeight: buttonHeight)
        }//: Button
    }
}

#Preview {
    ProfileView()
}
