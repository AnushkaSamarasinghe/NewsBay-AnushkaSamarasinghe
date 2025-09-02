//
//  ProfileIcon.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-09-02.
//

import SwiftUI

struct ProfileIcon: View {
    //MARK: - PROPERTIES
    let firstName: String
    let lastName: String
    @State var fontSize:CGFloat = 14
    @State var backgroundColor: Color = .primary1Color
    @State var fontColor: Color = .whiteColor
    @State var width: CGFloat = 32
    @State var height: CGFloat = 32
    
    @State var isShowImagePickerIcon: Bool = false
    var imagePickerButtonAction: (() -> Void)?
    
    var body: some View {
        //MARK: - BODY
        VStack {
            Circle()
                .fill(backgroundColor)
                .frame(width: width, height: height)
                .overlay(
                    Text("\(firstName.prefix(1).capitalized)\(lastName.prefix(1).capitalized)")
                        .font(.lexendDeca(.regular, size: fontSize))
                        .foregroundColor(fontColor)
                )
                .overlay {
                    if isShowImagePickerIcon {
                        Button {
                            imagePickerButtonAction?()
                        } label: {
                            Circle()
                                .fill(Color.secondaryColor)
                                .frame(width: 23, height: 23)
                                .overlay(
                                    Image(.camera)
                                        .frame(width: 12, height: 12)
                                        .foregroundColor(fontColor)
                                )
                        }//: Button
                        .padding([.top, .leading], 70)
                    }
                }
        } //:VStack
    }
}

#Preview {
    ProfileIcon(firstName: "Anushka", lastName: "Samarasinghe")
}
