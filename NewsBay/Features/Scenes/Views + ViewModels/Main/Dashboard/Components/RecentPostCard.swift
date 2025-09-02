//
//  RecentPostCard.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct RecentPostCard: View {
    //MARK: - PROPERTIES
    @State var cardTitle: String
    @State var cardDetail: String
    @State var author: User?
    
    @State var reactionsCount: String
    @State var commentsCount: String
    @State var postAgoTimeCount: String
    
    @State var cardForgroundColor: Color = .onSurfaceColor
    @State var cardHeight: CGFloat = 203
    @State var cornerRadius: CGFloat = 16
    var action: (() -> ())?
    
    var body: some View {
        //MARK: - BODY
        Button {
            action?()
        } label: {
            VStack {
                HStack(spacing: 10) {
                    ProfileIcon(firstName: author?.firstName ?? "",
                                lastName: author?.lastName ?? "",
                                fontSize: 12,
                                backgroundColor: .lineColor,
                                fontColor: .secondaryColor,
                                width: 32,
                                height: 32
                    )
                    
                    Text("\(author?.firstName ?? "") \(author?.lastName ?? "")")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    
                    Spacer()
                }//: HStack
                
                Spacer()
                
                HStack(spacing: 10) {
                    Text(cardTitle)
                        .font(.lexendDeca(.medium, size: 16))
                        .foregroundStyle(cardForgroundColor)
                        .multilineTextAlignment(.leading)
                    Spacer()
                }//: HStack
                
                HStack(spacing: 10) {
                    Text(cardDetail)
                        .font(.lexendDeca(.regular, size: 14))
                        .foregroundStyle(Color.secondaryColor)
                        .multilineTextAlignment(.leading)
                    Spacer()
                }//: HStack
                .padding(.top, 2)
                
                Spacer()
                
                HStack(spacing: 10) {
                    Text("❤️ \(reactionsCount)")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    
                    Text("💬 \(commentsCount)")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    
                    Text("🕒 \(postAgoTimeCount)")
                        .font(.lexendDeca(.light, size: 12))
                        .foregroundStyle(cardForgroundColor)
                    Spacer()
                }//: HStack
                Spacer()
            }//: VStack
            .padding([.top, .horizontal], 16)
            .frame(height: cardHeight)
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
