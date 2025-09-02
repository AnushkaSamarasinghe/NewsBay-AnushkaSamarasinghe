//
//  TempFile.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct TempFile: View {
    var viewType: String
    var body: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Text(viewType)
                Spacer()
            }
            Spacer()
        }
    }
}

#Preview {
    TempFile(viewType: "Temp File")
}
