//
//  CheckboxStyle.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-09-02.
//

import SwiftUI

struct CheckboxStyle: ToggleStyle {

    func makeBody(configuration: Self.Configuration) -> some View {

        return HStack {
            Image(systemName: configuration.isOn ? "checkmark.square" : "square")
                .resizable()
                .frame(width: 16, height: 16)
                .foregroundColor(configuration.isOn ? .secondaryColor : .secondaryColor)
                configuration.label
        }
        .onTapGesture { configuration.isOn.toggle() }

    }
}
