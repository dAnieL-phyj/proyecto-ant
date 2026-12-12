//
//  DetalleCategoriaViewModel.swift
//  proyecto-ant
//
//  Created by Alumno on 21/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class DetalleCategoriaViewModel {
    var gastos: [GastoItem] = []
    var cargando = false
    var mensajeError: String?

    private let categoriaOrden: Int
    private let gastoUseCases: GastoUseCases
    private let onSesionExpirada: () -> Void

    init(categoriaOrden: Int, gastoUseCases: GastoUseCases, onSesionExpirada: @escaping () -> Void) {
        self.categoriaOrden = categoriaOrden
        self.gastoUseCases = gastoUseCases
        self.onSesionExpirada = onSesionExpirada
    }

    var gastosDelMes: [GastoItem] {
        gastos.filter {
            $0.categoriaOrden == categoriaOrden
                && Calendar.current.isDate($0.fecha, equalTo: .now, toGranularity: .month)
        }
    }

    var totalDelMes: Decimal {
        gastosDelMes.reduce(0) { $0 + $1.monto }
    }

    func cargar() async {
        cargando = true
        defer { cargando = false }
        await ejecutar { gastos = try await gastoUseCases.obtenerGastos() }
    }

    func eliminar(_ gasto: GastoItem) async {
        await ejecutar {
            try await gastoUseCases.eliminarGasto(id: gasto.id)
            gastos.removeAll() { $0.id == gasto.id }
        }
    }

    private func ejecutar(_ accion: () async throws -> Void) async {
        mensajeError = nil
        do {
            try await accion()
        } catch GastoError.sesionExpirada {
            onSesionExpirada()
        } catch {
            mensajeError = error.localizedDescription
        }
    }
}
