//
//  AmountButton.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct AmountButton: View {
    let label: String
    var isOutline: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(isOutline ? AppTypography.body : AppTypography.sectionTitle)
                .foregroundColor(isOutline ? AppColor.textSecondary : .white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isOutline ? AppColor.surface : AppColor.orangePrimary)
                .cornerRadius(AppLayout.cardCornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: AppLayout.cardCornerRadius)
                        .stroke(isOutline ? AppColor.border : Color.clear, lineWidth: 1)
                )
        }
    }
}
