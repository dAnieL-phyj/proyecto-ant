//
//  GastoDTO.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

struct GastoPayload:  Codable {
    let monto: Double?
    let fecha: String?
    let categoria: String?
    let categoriaOrden: Int?
}

struct GastoDTO: Decodable {
    let id: String
    let payload: GastoPayload
    
    func toDomain() -> GastoItem? {
        guard let monto = payload.monto, let fecha = payload.fecha else { return nil }
        return GastoItem(
            id: id,
            monto: Decimal(string: "\(monto)") ?? 0,
            fecha: Self.parsear(fecha),
            categoriaNombre: payload.categoria ?? "Otros",
            categoriaOrden: payload.categoriaOrden ?? 4
        )
    }
    
    private static func parsear(_ texto: String) -> Date {
        let conFracciones = ISO8601DateFormatter()
        conFracciones.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let simple = ISO8601DateFormatter()
        return conFracciones.date(from: texto) ?? simple.date(from: texto) ?? .now
    }
}

extension GastoPayload {
    init(monto: Decimal, fecha: Date, categoriaNombre: String, categoriaOrden: Int) {
        self.init(
            monto: (monto as NSDecimalNumber).doubleValue,
            fecha: fecha.formatted(.iso8601),
            categoria: categoriaNombre,
            categoriaOrden: categoriaOrden
        )
    }
}
