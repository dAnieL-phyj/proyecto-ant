//
//  CategoriaSeed.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import Foundation
import SwiftData

enum CategoriaSeed {
    static func crearCategoriasPorDefecto(context: ModelContext) {
        let descriptor = FetchDescriptor<Categoria>()
        let categoriasExistentes = (try? context.fetch(descriptor)) ?? []

        guard categoriasExistentes.isEmpty else {
            return // ya hay categorías, no se vuelve a sembrar
        }

        let categoriasPorDefecto = [
            Categoria(nombre: "Transporte", icono: "car.fill", colorHex: "3378DB", orden: 0),
            Categoria(nombre: "Snacks", icono: "popcorn.fill", colorHex: "EF9F27", orden: 1),
            Categoria(nombre: "Bebidas", icono: "cup.and.saucer.fill", colorHex: "1D9E8B", orden: 2),
            Categoria(nombre: "Comida fuera", icono: "fork.knife", colorHex: "D85A30", orden: 3),
            Categoria(nombre: "Otros", icono: "ellipsis.circle.fill", colorHex: "878783", orden: 4),
        ]

        for categoria in categoriasPorDefecto {
            context.insert(categoria)
        }
    }
}
