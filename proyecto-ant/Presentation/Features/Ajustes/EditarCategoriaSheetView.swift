//
//  File.swift
//  proyecto-ant
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI
import SwiftData

struct EditarCategoriaSheetView: View {
    let categoria: Categoria

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var nombre: String
    @State private var icono: String

    private let iconos = ["car.fill", "bus.fill", "popcorn.fill", "cup.and.saucer.fill", "fork.knife",
                          "cart.fill", "bag.fill", "gamecontroller.fill", "pills.fill", "ellipsis.circle.fill"]

    init(categoria: Categoria) {
        self.categoria = categoria
        _nombre = State(initialValue: categoria.nombre)
        _icono = State(initialValue: categoria.icono)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("Editar categoría")
                .font(AppTypography.sectionTitle)
                .foregroundColor(AppColor.orangeDark)
                .padding(.top, 24)

            AppTextField(label: "NOMBRE", text: $nombre)
                .padding(.horizontal, AppLayout.screenPadding)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                ForEach(iconos, id: \.self) { simbolo in
                    Button { icono = simbolo } label: {
                        Image(systemName: simbolo)
                            .frame(width: 44, height: 44)
                            .foregroundColor(icono == simbolo ? .white : AppColor.textSecondary)
                            .background(icono == simbolo ? categoria.color : AppColor.surface, in: Circle())
                    }
                }
            }
            .padding(.horizontal, AppLayout.screenPadding)

            Text("Este cambio también afecta tus gastos anteriores.")
                .font(AppTypography.caption)
                .foregroundColor(AppColor.textSecondary)

            PrimaryButton(title: "Guardar", action: guardar)
                .padding(.horizontal, AppLayout.screenPadding)

            Spacer()
        }
        .background(AppColor.background.ignoresSafeArea())
        .presentationDetents([.medium])
    }

    private func guardar() {
        let limpio = nombre.trimmingCharacters(in: .whitespaces)
        guard !limpio.isEmpty else { return }
        categoria.nombre = limpio
        categoria.icono = icono
        try? context.save()
        dismiss()
    }
}
