//
//  Categoria.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Categoria {
    var nombre: String
    var icono: String       // nombre de un SF Symbol, ej: "car.fill"
    var orden: Int

    init(nombre: String, icono: String, colorHex: String, orden: Int) {
        self.nombre = nombre
        self.icono = icono
        self.orden = orden
    }
    
    var color: Color {
        AppColor.categoryColors[orden % AppColor.categoryColors.count]
    }
}
