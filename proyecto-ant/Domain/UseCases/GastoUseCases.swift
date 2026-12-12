//
//  GastoUseCases.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

enum GastoError: LocalizedError {
    case sesionExpirada, sinConexion, respuestaInvalida, desconocido

    var errorDescription: String? {
        switch self {
        case .sesionExpirada: "Tu sesión expiró. Vuelve a iniciar sesión."
        case .sinConexion: "No hay conexión con el servidor."
        case .respuestaInvalida: "El servidor respondió con un formato inesperado."
        case .desconocido: "Ocurrió un error. Intenta de nuevo."
        }
    }
}

struct GastoUseCases {
    private let repository: GastoRepository

    init(repository: GastoRepository) {
        self.repository = repository
    }

    func obtenerGastos() async throws -> [GastoItem] {
        try await repository.obtenerGastos().sorted { $0.fecha > $1.fecha }
    }
    
    func crearGasto(monto: Decimal, fecha: Date = .now, categoriaNombre: String, categoriaOrden: Int) async throws -> GastoItem {
        try await repository.crearGasto(monto: monto, fecha: fecha, categoriaNombre: categoriaNombre, categoriaOrden: categoriaOrden)
    }
    
    func actualizarGasto(_ gasto: GastoItem) async throws -> GastoItem {
        try await repository.actualizarGasto(gasto)
    }
    
    func eliminarGasto(id: String) async throws {
        try await repository.eliminarGasto(id: id)
    }
    
    func obtenerGasto(id: String) async throws -> GastoItem {
        try await repository.obtenerGasto(id: id)
    }
}
