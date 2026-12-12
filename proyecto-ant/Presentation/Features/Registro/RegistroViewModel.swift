//
//  RegistroViewModel.swift
//  proyecto-ant
//
//  Created by Alumno on 21/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class RegistroViewModel {
    var gastos: [GastoItem] = []
    var mensajeError: String?

    private let gastoUseCases: GastoUseCases
    private let onSesionExpirada: () -> Void

    init(gastoUseCases: GastoUseCases, onSesionExpirada: @escaping () -> Void) {
        self.gastoUseCases = gastoUseCases
        self.onSesionExpirada = onSesionExpirada
    }

    var totalHoy: Decimal {
        gastos.filter { Calendar.current.isDateInToday($0.fecha) }.reduce(0) { $0 + $1.monto }
    }

    func cargar() async {
        await ejecutar { gastos = try await gastoUseCases.obtenerGastos() }
    }

    func registrar(monto: Decimal, categoria: Categoria) async {
        await ejecutar {
            let nuevo = try await gastoUseCases.crearGasto(
                monto: monto,
                categoriaNombre: categoria.nombre,
                categoriaOrden: categoria.orden
            )
            gastos.insert(nuevo, at: 0)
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
