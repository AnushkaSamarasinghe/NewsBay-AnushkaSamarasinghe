//
//  BaseViewModifier.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-09-02.
//

import SwiftUI

extension View {
    func withBaseViewMod() -> some View {
        modifier(BaseViewModifier())
    }
}

struct BaseViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        ZStack(alignment: .center) {
            Color.clear
                .ignoresSafeArea()
            
            content
        }//:ZStack
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .toolbar {
            ToolbarItem(placement: .keyboard) {
                keyboardTopToolbar()
            }
        }
        .navigationBarHidden(true)
    }
    
    func keyboardTopToolbar() -> some View {
        Button(action: {
            UIApplication.shared.endEditing()
        }, label: {
            Text("Done")
                .font(.system(size: 16))
        })
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

extension UIApplication {
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder),
                   to: nil,
                   from: nil,
                   for: nil)
    }
}
