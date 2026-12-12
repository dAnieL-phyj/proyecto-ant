//
//  File.swift
//  proyecto-ant
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI
import SwiftData

struct AjustesView: View {
    @Environment(AppContainer.self) private var container
    @Query(sort: \Categoria.orden) private var categorias: [Categoria]

    var body: some View {
        NavigationStack {
            List {
                Section("Categorías") {
                    ForEach(categorias) { categoria in
                        NavigationLink {
                            DetalleCategoriaView(categoria: categoria, viewModel: container.makeDetalleCategoriaViewModel(categoriaOrden: categoria.orden))
                        } label: {
                            HStack(spacing: 12) {
                                Circle()
                                    .fill(categoria.color)
                                    .frame(width: 32, height: 32)
                                    .overlay(
                                        Image(systemName: categoria.icono)
                                            .font(.system(size: 14))
                                            .foregroundColor(.white)
                                    )
                                Text(categoria.nombre)
                                    .font(AppTypography.body)
                                    .foregroundColor(AppColor.textPrimary)
                            }
                        }
                        .listRowBackground(AppColor.surface)
                    }
                }

                Section("Atajo del iPhone") {
                    Text("Próximamente: registra un gasto desde el Botón de Acción.")
                        .font(AppTypography.caption)
                        .foregroundColor(AppColor.textSecondary)
                        .listRowBackground(AppColor.surface)
                }

                Section {
                    Button("Cerrar sesión", role: .destructive) {
                        container.cerrarSesion()
                    }
                    .listRowBackground(AppColor.surface)
                }
            }
            .scrollContentBackground(.hidden)
            .background(AppColor.background)
            .navigationTitle("Ajustes")
        }
    }
}

#Preview {
    let container = try! ModelContainer(for: Categoria.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    CategoriaSeed.crearCategoriasPorDefecto(context: container.mainContext)
    return AjustesView()
        .environment(AppContainer())
        .modelContainer(container)
}
