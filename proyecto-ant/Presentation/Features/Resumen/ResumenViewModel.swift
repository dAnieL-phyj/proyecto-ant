//
//  ResumenViewModel.swift
//  proyecto-ant
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI
import Observation

@MainActor
@Observable
final class ResumenViewModel {
    enum Periodo: String, CaseIterable { case dia = "Día", semana = "Semana", mes = "Mes" }

    struct Desglose: Identifiable {
        let orden: Int
        let nombre: String
        let total: Decimal
        var id: Int { orden }
        var color: Color { AppColor.categoryColors[abs(orden) % AppColor.categoryColors.count] }
    }

    var periodo: Periodo = .dia
    var gastos: [GastoItem] = []
    var cargando = false
    var mensajeError: String?

    private let gastoUseCases: GastoUseCases
    private let onSesionExpirada: () -> Void

    init(gastoUseCases: GastoUseCases, onSesionExpirada: @escaping () -> Void) {
        self.gastoUseCases = gastoUseCases
        self.onSesionExpirada = onSesionExpirada
    }

    private var calendarioISO: Calendar {
        var calendario = Calendar(identifier: .iso8601)
        calendario.timeZone = .current
        return calendario
    }

    var filtrados: [GastoItem] {
        gastos.filter { gasto in
            switch periodo {
            case .dia: Calendar.current.isDateInToday(gasto.fecha)
            case .semana: calendarioISO.dateInterval(of: .weekOfYear, for: .now)?.contains(gasto.fecha) ?? false
            case .mes: Calendar.current.isDate(gasto.fecha, equalTo: .now, toGranularity: .month)
            }
        }
    }

    var total: Decimal {
        filtrados.reduce(0) { $0 + $1.monto }
    }

    var desglose: [Desglose] {
        Dictionary(grouping: filtrados, by: \.categoriaOrden)
            .map { orden, items in
                Desglose(orden: orden, nombre: items[0].categoriaNombre, total: items.reduce(0) { $0 + $1.monto })
            }
            .sorted { $0.total > $1.total }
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
            mensajeError = error.localizedDescription
        }
    }
}
