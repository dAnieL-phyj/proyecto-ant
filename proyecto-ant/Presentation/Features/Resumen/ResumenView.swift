//
//  ResumenViewModel.swift
//  proyecto-ant
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI
import Charts

struct ResumenView: View {
    @State private var viewModel: ResumenViewModel

    init(viewModel: ResumenViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Resumen")
                    .font(.largeTitle.bold())
                    .foregroundStyle(AppColor.textPrimary)

                PeriodSelector(seleccion: $viewModel.periodo)
                    .foregroundStyle(AppColor.orangeDark    )

                totalCard

                if let mensaje = viewModel.mensajeError {
                    Text(mensaje).font(.footnote).foregroundStyle(.red)
                }

                if viewModel.desglose.isEmpty {
                    Text("Sin gastos en este periodo")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 24)
                } else {
                    grafico
                    destacado
                }
            }
            .padding()
        }
        .background(AppColor.background)
        .task { await viewModel.cargar() }
        .refreshable { await viewModel.cargar() }
    }

    private var totalCard: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Total gastado").font(.subheadline).foregroundStyle(.secondary)
            Text("S/ \(viewModel.total.formatted(.number.precision(.fractionLength(2))))")
                .font(.system(size: 40, weight: .bold))
                .foregroundStyle(AppColor.orangePrimary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private var grafico: some View {
        Chart(viewModel.desglose) { item in
            BarMark(
                x: .value("Categoría", item.nombre),
                y: .value("Total", item.total)
            )
            .foregroundStyle(item.color)
            .cornerRadius(6)
        }
        .frame(height: 200)
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    @ViewBuilder
    private var destacado: some View {
        if let top = viewModel.desglose.first {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Categoría con más gasto").font(.subheadline).foregroundStyle(.secondary)
                    Text(top.nombre).font(.title3.bold())
                }
                Spacer()
                Text("S/ \(top.total.formatted(.number.precision(.fractionLength(2))))")
                    .font(.title3.bold())
                    .foregroundStyle(top.color)
            }
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: 16))
        }
    }
}
