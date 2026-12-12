//
//  GastoRepository.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

protocol GastoRepository {
    func obtenerGastos() async throws -> [GastoItem]
    func crearGasto(monto: Decimal, fecha: Date, categoriaNombre: String, categoriaOrden: Int) async throws -> GastoItem
    func actualizarGasto(_ gasto: GastoItem) async throws -> GastoItem
    func eliminarGasto(id: String) async throws
    func obtenerGasto(id: String) async throws -> GastoItem
}
