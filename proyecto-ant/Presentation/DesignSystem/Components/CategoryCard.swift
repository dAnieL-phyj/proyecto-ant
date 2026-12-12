//
//  AppTextField.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct CategoryCard: View {
    let categoria: Categoria
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Circle()
                    .fill(categoria.color)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: categoria.icono)
                            .foregroundColor(.white)
                            .font(.system(size: 16))
                    )

                Text(categoria.nombre)
                    .font(AppTypography.caption)
                    .foregroundColor(AppColor.textPrimary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(AppColor.surface)
            .cornerRadius(AppLayout.cardCornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: AppLayout.cardCornerRadius)
                    .stroke(AppColor.border, lineWidth: 1)
            )
        }
    }
}
