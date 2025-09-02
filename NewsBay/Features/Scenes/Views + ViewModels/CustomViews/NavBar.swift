//
//  NavBar.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct NavBar: View {
    let title: String
    var action: (() -> ())?
    
    var body: some View {
        ZStack {
            HStack {
                Button {
                    action?()
                } label: {
                    Image("back")
                        .renderingMode(.template)
                        .frame(width: 20,height: 20)
                        .foregroundStyle(Color.secondaryColor)
                }//: Button
                .padding(.leading, 8)
                
                Spacer()
            }//: HStack
            
            Text(title)
                .font(.lexendDeca(.regular, size: 18))
                .foregroundStyle(Color.secondaryColor)
        }//: ZStack
    }
}

#Preview {
    NavBar(title: "Profile")
}
