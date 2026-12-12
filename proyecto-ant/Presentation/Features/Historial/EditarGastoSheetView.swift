//
//  Historial.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI
import SwiftData

struct EditarGastoSheetView: View {
    let gasto: GastoItem
    var onGuardar: (GastoItem) -> Void

    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Categoria.orden) private var categorias: [Categoria]
    @State private var categoriaOrden: Int
    @State private var montoTexto: String

    private let montosRapidos: [Decimal] = [1, 2, 5, 10]

    init(gasto: GastoItem, onGuardar: @escaping (GastoItem) -> Void) {
        self.gasto = gasto
        self.onGuardar = onGuardar
        _categoriaOrden = State(initialValue: gasto.categoriaOrden)
        _montoTexto = State(initialValue: "\(gasto.monto)")
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("Editar gasto")
                .font(AppTypography.sectionTitle)
                .foregroundColor(AppColor.orangeDark)
                .padding(.top, 24)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(categorias) { categoria in
                        Button { categoriaOrden = categoria.orden } label: {
                            VStack(spacing: 6) {
                                Circle()
                                    .fill(categoria.color)
                                    .frame(width: 36, height: 36)
                                    .overlay(Image(systemName: categoria.icono).foregroundColor(.white).font(.system(size: 14)))
                                    .overlay(
                                        Circle()
                                            .stroke(AppColor.orangePrimary, lineWidth: categoriaOrden == categoria.orden ? 2 : 0)
                                            .padding(-3)
                                    )
                                Text(categoria.nombre)
                                    .font(AppTypography.caption)
                                    .foregroundColor(AppColor.textSecondary)
                            }
                        }
                    }
                }
                .padding(.horizontal, AppLayout.screenPadding)
            }

            VStack(spacing: 12) {
                TextField("S/ 0.00", text: $montoTexto)
                    .keyboardType(.decimalPad)
                    .font(AppTypography.totalAmount)
                    .foregroundColor(AppColor.orangeDark)
                    .multilineTextAlignment(.center)

                HStack(spacing: 12) {
                    ForEach(montosRapidos, id: \.self) { monto in
                        AmountButton(label: "S/ \(monto)", isOutline: true) { montoTexto = "\(monto)" }
                    }
                }
            }
            .padding(.horizontal, AppLayout.screenPadding)

            PrimaryButton(title: "Guardar cambios", action: guardar)
                .padding(.horizontal, AppLayout.screenPadding)

            Spacer()
        }
        .background(AppColor.background.ignoresSafeArea())
        .presentationDetents([.medium])
    }

    private func guardar() {
        guard let monto = Decimal(string: montoTexto), monto > 0,
              let categoria = categorias.first(where: { $0.orden == categoriaOrden }) else { return }
        var editado = gasto
        editado.monto = monto
        editado.categoriaNombre = categoria.nombre
        editado.categoriaOrden = categoria.orden
        onGuardar(editado)
        dismiss()
    }
}
