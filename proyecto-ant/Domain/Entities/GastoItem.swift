//
//  GastoItem.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

struct GastoItem: Identifiable, Equatable {
    let id: String
    var monto: Decimal
    var fecha: Date
    var categoriaNombre: String
    var categoriaOrden: Int
}
