//
//  GastoRepositoryImpl.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

final class GastoRepositoryImpl: GastoRepository {
    private let api: ApiFetch

    init(api: ApiFetch) {
        self.api = api
    }

    func obtenerGastos() async throws -> [GastoItem] {
        let dtos: [GastoDTO] = try await ejecutar {
            try await api.send("api/data", requiresAuth: true)
        }
        return dtos.compactMap { $0.toDomain() }
    }

    func crearGasto(monto: Decimal, fecha: Date, categoriaNombre: String, categoriaOrden: Int) async throws -> GastoItem {
        let payload = GastoPayload(monto: monto, fecha: fecha, categoriaNombre: categoriaNombre, categoriaOrden: categoriaOrden)
        let dto: GastoDTO = try await ejecutar {
            try await api.send("api/data", method: "POST", body: payload, requiresAuth: true)
        }
        guard let gasto = dto.toDomain() else { throw GastoError.respuestaInvalida }
        return gasto
    }
    
    func actualizarGasto(_ gasto: GastoItem) async throws -> GastoItem {
        let payload = GastoPayload(monto: gasto.monto, fecha: gasto.fecha, categoriaNombre: gasto.categoriaNombre, categoriaOrden: gasto.categoriaOrden)
        let dto: GastoDTO = try await ejecutar {
            try await api.send("api/data/\(gasto.id)", method: "PUT", body: payload, requiresAuth: true)
        }
        guard let actualizado = dto.toDomain() else { throw GastoError.respuestaInvalida }
        return actualizado
    }
    
    func eliminarGasto(id: String) async throws {
        try await ejecutar {
            try await api.sendSinRespuesta("api/data/\(id)", method: "DELETE", requiresAuth: true)
        }
    }
    
    func obtenerGasto(id: String) async throws -> GastoItem {
        let dto: GastoDTO = try await ejecutar {
            try await api.send("api/data/\(id)", requiresAuth: true)
        }
        guard let gasto = dto.toDomain() else { throw GastoError.respuestaInvalida }
        return gasto
    }
    
    // Traduce los errores de red a errores del dominio, para no repetirlo en cada método
    private func ejecutar<T>(_ operacion: () async throws -> T) async throws -> T {
        do {
            return try await operacion()
        } catch ApiError.http(401) {
            throw GastoError.sesionExpirada
        } catch ApiError.http(_) {
            throw GastoError.desconocido
        } catch ApiError.sinConexion {
            throw GastoError.sinConexion
        } catch is DecodingError {
            throw GastoError.respuestaInvalida
        }
    }
}
