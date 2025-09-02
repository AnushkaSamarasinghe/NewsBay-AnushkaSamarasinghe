//
//  FeaturedPostCard.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct FeaturedPostCard: View {
    //MARK: - PROPERTIES
    @State var cardTitle: String
    @State var cardImage: String
    @State var author: User?
    @State var reactionsCount: String
    @State var cardForgroundColor: Color = .onSurfaceColor
    @State var cardWidth: CGFloat = 260
    @State var cardHeight: CGFloat = 260
    @State var cornerRadius: CGFloat = 20
    var action: (() -> ())?
    
    var body: some View {
        //MARK: - BODY
        Button {
            action?()
        } label: {
            VStack {
                VStack {
                    if cardImage != "" {
                        Image(cardImage)
                    } else {
                        Text("📖")
                    }
                }
                .frame(width: cardWidth, height: cardHeight * 0.6)
                .foregroundStyle(cardForgroundColor)
                .background(
                    UnevenRoundedRectangle(cornerRadii: .init(
                        topLeading: cornerRadius,
                        bottomLeading: 00.0,
                        bottomTrailing: 00.0,
                        topTrailing: cornerRadius),
                                           style: .continuous)
                    .fill(Color.primary1Color)
                )
                
                Spacer()
                
                HStack(spacing: 10) {
                    Text(cardTitle)
                        .font(.lexendDeca(.medium, size: 16))
                        .foregroundStyle(cardForgroundColor)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                    Spacer()
                }
                
                Spacer()
                
                HStack(spacing: 10) {
                    Text("👤 \(author?.firstName ?? "") \(author?.lastName ?? "")")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    
                    Text("❤️ \(reactionsCount)")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    
                    Spacer()
                }//: HStack
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(width: cardWidth, height: cardHeight)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.white)
                    .shadow(color: .secondaryColor.opacity(0.2), radius: 8, x: 0, y: 6)
            )
            
        }//: Button
    }
}

#Preview {
    DashboardView()
}
