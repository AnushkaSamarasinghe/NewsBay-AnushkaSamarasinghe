//
//  SearchField.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct SearchField: View {
    @Binding var query: String
    @State var textFieldName: String = "Search posts ..."
    @State var textFieldColor: Color = .surfaceColor
    @State var imageWidth: CGFloat = 16
    @State var imageHeight: CGFloat = 16
    @State var textFieldWidth: CGFloat = 335
    @State var textFieldHeight: CGFloat = 40
    @State var cornerRadius:CGFloat = 24
    
    var body: some View {
        HStack{
            Image("search")
                .resizable()
                .frame(width: imageWidth, height: imageHeight)
            
            TextField("", text: $query, prompt: Text(textFieldName))
                .font(.lexendDeca(.light, size: 12))
        }//HStack
        .padding(.horizontal, 16)
        .frame(minWidth: textFieldWidth, maxHeight: textFieldHeight)
        .foregroundStyle(Color.onSurfaceColor)
        .background(Color.surfaceColor)
        .cornerRadius(cornerRadius)
    }
}

#Preview {
    SearchField(query: .constant(""))
}
