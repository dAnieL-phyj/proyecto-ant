//
//  AmountSheetView.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI
import SwiftData

struct RegistroRapidoView: View {
    @Query(sort: \Categoria.orden) private var categorias: [Categoria]
    @State private var viewModel: RegistroViewModel
    @State private var categoriaSeleccionada: Categoria?

    init(viewModel: RegistroViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: AppLayout.sectionSpacing) {
                header

                Text("Elige una categoría")
                    .font(AppTypography.sectionTitle)
                    .foregroundColor(AppColor.orangeDark)
                    .padding(.horizontal, AppLayout.screenPadding)

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: AppLayout.cardSpacing) {
                    ForEach(categorias) { categoria in
                        CategoryCard(categoria: categoria) { categoriaSeleccionada = categoria }
                    }
                }
                .padding(.horizontal, AppLayout.screenPadding)

                if let mensaje = viewModel.mensajeError {
                    Text(mensaje)
                        .font(AppTypography.caption)
                        .foregroundColor(.red)
                        .padding(.horizontal, AppLayout.screenPadding)
                }

                Spacer()
            }
            .padding(.top, 24)
        }
        .task { await viewModel.cargar() }
        .sheet(item: $categoriaSeleccionada) { categoria in
            AmountSheetView(categoria: categoria) { monto in
                Task { await viewModel.registrar(monto: monto, categoria: categoria) }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Gastado hoy")
                .font(AppTypography.caption)
                .foregroundColor(AppColor.textSecondary)
            Text("S/ \(viewModel.totalHoy)")
                .font(AppTypography.totalAmount)
                .foregroundColor(AppColor.orangeDark)
        }
        .padding(.horizontal, AppLayout.screenPadding)
    }
}
