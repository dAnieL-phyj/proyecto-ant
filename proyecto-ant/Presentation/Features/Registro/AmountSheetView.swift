//
//  AmountSheetView.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct AmountSheetView: View {
    let categoria: Categoria
    var onGuardar: (Decimal) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var mostrarOtroMonto = false
    @State private var montoTexto = ""

    private let montosRapidos: [Decimal] = [1, 2, 5, 10]

    var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 8) {
                Circle()
                    .fill(categoria.color)
                    .frame(width: 16, height: 16)
                Text(categoria.nombre)
                    .font(AppTypography.sectionTitle)
                    .foregroundColor(AppColor.textPrimary)
            }
            .padding(.top, 24)

            Text("Elige un monto")
                .font(AppTypography.body)
                .foregroundColor(AppColor.textSecondary)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(montosRapidos, id: \.self) { monto in
                    AmountButton(label: "S/ \(monto)") {
                        onGuardar(monto)
                        dismiss()
                    }
                }

                AmountButton(label: "Otro monto", isOutline: true) {
                    mostrarOtroMonto = true
                }
            }
            .padding(.horizontal, AppLayout.screenPadding)

            if mostrarOtroMonto {
                VStack(spacing: 12) {
                    TextField("S/ 0.00", text: $montoTexto)
                        .keyboardType(.decimalPad)
                        .font(AppTypography.totalAmount)
                        .foregroundColor(AppColor.orangeDark)
                        .multilineTextAlignment(.center)

                    PrimaryButton(title: "Guardar") {
                        if let monto = Decimal(string: montoTexto), monto > 0 {
                            onGuardar(monto)
                            dismiss()
                        }
                    }
                }
                .padding(.horizontal, AppLayout.screenPadding)
            }

            Spacer()
        }
        .background(AppColor.background.ignoresSafeArea())
        .presentationDetents([.medium])
    }
}
