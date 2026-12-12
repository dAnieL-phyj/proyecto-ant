//
//  Historial.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct HistorialView: View {
    @State private var viewModel: HistorialViewModel
    
    init(viewModel: HistorialViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppColor.background.ignoresSafeArea()

                if viewModel.cargando && viewModel.gastos.isEmpty {
                    ProgressView()
                } else if let mensaje = viewModel.mensajeError {
                    VStack(spacing: 16) {
                        Text(mensaje)
                            .font(AppTypography.body)
                            .foregroundColor(AppColor.textSecondary)
                            .multilineTextAlignment(.center)
                        PrimaryButton(title: "Reintentar") {
                            Task { await viewModel.cargar() }
                        }
                    }
                    .padding(AppLayout.screenPadding)
                } else if viewModel.gastos.isEmpty {
                    Text("Aún no hay gastos en el servidor")
                        .font(AppTypography.body)
                        .foregroundColor(AppColor.textSecondary)
                } else {
                    lista
                }
            }
            .navigationTitle("Historial")
            .task { await viewModel.cargar() }
            .sheet(item: $viewModel.gastoAEditar) { gasto in
                EditarGastoSheetView(gasto: gasto) { editado in
                    Task { await viewModel.actualizar(editado) }
                }
            }
        }
    }

    private var lista: some View {
        List {
            ForEach(viewModel.grupos, id: \.fecha) { grupo in
                Section {
                    ForEach(grupo.gastos) { gasto in
                        GastoItemRow(gasto: gasto)
                            .contentShape(Rectangle())
                            .onTapGesture { Task { await viewModel.abrirEdicion(gasto) } }
                    }
                } header: {
                    HStack {
                        Text(viewModel.etiquetaFecha(grupo.fecha))
                        Spacer()
                        Text("S/ \(grupo.total)")
                    }
                    .font(AppTypography.caption)
                    .foregroundColor(AppColor.textSecondary)
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .refreshable { await viewModel.cargar() }
    }
}
