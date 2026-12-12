//
//  HistorialViewModel.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class HistorialViewModel {
    var gastos: [GastoItem] = []
    var cargando = false
    var mensajeError: String?
    var gastoAEditar: GastoItem?

    private let gastoUseCases: GastoUseCases
    private let onSesionExpirada: () -> Void

    init(gastoUseCases: GastoUseCases, onSesionExpirada: @escaping () -> Void) {
        self.gastoUseCases = gastoUseCases
        self.onSesionExpirada = onSesionExpirada
    }

    var grupos: [(fecha: Date, gastos: [GastoItem], total: Decimal)] {
        Dictionary(grouping: gastos) { Calendar.current.startOfDay(for: $0.fecha) }
            .map { fecha, delDia in
                (fecha, delDia, delDia.reduce(0) { $0 + $1.monto })
            }
            .sorted { $0.fecha > $1.fecha }
    }

    func cargar() async {
        cargando = true
        mensajeError = nil
        defer { cargando = false }
        do {
            gastos = try await gastoUseCases.obtenerGastos()
        } catch GastoError.sesionExpirada {
            onSesionExpirada()
        } catch {
            mensajeError = (error as? LocalizedError)?.errorDescription ?? "Ocurrió un error. Intenta de nuevo."
        }
    }

    func actualizar(_ gasto: GastoItem) async {
        mensajeError = nil
        do {
            let actualizado = try await gastoUseCases.actualizarGasto(gasto)
            if let indice = gastos.firstIndex(where: { $0.id == actualizado.id }) {
                gastos[indice] = actualizado
            }
        } catch GastoError.sesionExpirada {
            onSesionExpirada()
        } catch {
            mensajeError = error.localizedDescription
        }
    }
    
    func abrirEdicion(_ gasto: GastoItem) async {
        mensajeError = nil
        do {
            gastoAEditar = try await gastoUseCases.obtenerGasto(id: gasto.id)
        } catch GastoError.sesionExpirada {
            onSesionExpirada()
        } catch {
            mensajeError = error.localizedDescription
        }
    }
    
    func etiquetaFecha(_ fecha: Date) -> String {
        if Calendar.current.isDateInToday(fecha) { return "Hoy" }
        if Calendar.current.isDateInYesterday(fecha) { return "Ayer" }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_PE")
        formatter.dateFormat = "d 'de' MMMM"
        return formatter.string(from: fecha)
    }
}
