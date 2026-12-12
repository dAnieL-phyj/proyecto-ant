//
//  GastoItemRow.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import SwiftUI

extension GastoItem {
    var color: Color {
        AppColor.categoryColors[abs(categoriaOrden) % AppColor.categoryColors.count]
    }

    var icono: String {
        let iconos = ["car.fill", "popcorn.fill", "cup.and.saucer.fill", "fork.knife", "ellipsis.circle.fill"]
        return iconos[abs(categoriaOrden) % iconos.count]
    }
}

struct GastoItemRow: View {
    let gasto: GastoItem

    private var hora: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_PE")
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: gasto.fecha)
    }

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(gasto.color)
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: gasto.icono)
                        .foregroundColor(.white)
                        .font(.system(size: 14))
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(gasto.categoriaNombre)
                    .font(AppTypography.body)
                    .foregroundColor(AppColor.textPrimary)
                Text(hora)
                    .font(AppTypography.caption)
                    .foregroundColor(AppColor.textSecondary)
            }

            Spacer()

            Text("S/ \(gasto.monto)")
                .font(AppTypography.body)
                .foregroundColor(AppColor.textPrimary)
        }
        .padding(.vertical, 4)
    }
}
