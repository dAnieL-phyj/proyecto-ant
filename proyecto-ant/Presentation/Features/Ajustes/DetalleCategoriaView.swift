//
//  File.swift
//  proyecto-ant
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI

struct DetalleCategoriaView: View {
    let categoria: Categoria
    @State private var viewModel: DetalleCategoriaViewModel
    @State private var editando = false

    init(categoria: Categoria, viewModel: DetalleCategoriaViewModel) {
        self.categoria = categoria
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: AppLayout.sectionSpacing) {
            HStack(spacing: 12) {
                Circle()
                    .fill(categoria.color)
                    .frame(width: 48, height: 48)
                    .overlay(Image(systemName: categoria.icono).foregroundColor(.white))
                VStack(alignment: .leading, spacing: 2) {
                    Text("Este mes")
                        .font(AppTypography.caption)
                        .foregroundColor(AppColor.textSecondary)
                    Text("S/ \(viewModel.totalDelMes)")
                        .font(AppTypography.totalAmount)
                        .foregroundColor(AppColor.orangeDark)
                }
            }
            .padding(.horizontal, AppLayout.screenPadding)

            if let mensaje = viewModel.mensajeError {
                Text(mensaje)
                    .font(AppTypography.caption)
                    .foregroundColor(.red)
                    .padding(.horizontal, AppLayout.screenPadding)
            }

            if viewModel.cargando && viewModel.gastos.isEmpty {
                ProgressView().frame(maxWidth: .infinity)
                Spacer()
            } else if viewModel.gastosDelMes.isEmpty {
                Text("Sin gastos en \(categoria.nombre) este mes")
                    .font(AppTypography.body)
                    .foregroundColor(AppColor.textSecondary)
                    .padding(.horizontal, AppLayout.screenPadding)
                Spacer()
            } else {
                List {
                    ForEach(viewModel.gastosDelMes) { GastoItemRow(gasto: $0) }
                        .onDelete { indices in
                            let aBorrar = indices.map { viewModel.gastosDelMes[$0] }
                            Task { for gasto in aBorrar { await viewModel.eliminar(gasto) } }
                        }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .padding(.top, AppLayout.sectionSpacing)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(AppColor.background.ignoresSafeArea())
        .navigationTitle(categoria.nombre)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button("Editar") { editando = true }
                .tint(AppColor.orangePrimary)
        }
        .task { await viewModel.cargar() }
        .sheet(isPresented: $editando) {
            EditarCategoriaSheetView(categoria: categoria)
        }
    }
}
