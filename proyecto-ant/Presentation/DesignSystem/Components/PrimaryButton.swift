//
//  PrimaryButton.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTypography.sectionTitle)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(AppColor.orangePrimary)
                .cornerRadius(AppLayout.cardCornerRadius)
        }
    }
}
