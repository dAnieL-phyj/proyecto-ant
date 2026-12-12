//
//  AppStyle.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

enum AppColor {
    // Fondo y superficies
    static let background = Color("background-color")
    static let surface = Color("surface-color")
    static let border = Color("border-color")

    // Marca
    static let orangePrimary = Color("orange-color")
    static let orangeDark = Color("orange-dark-color")

    // Texto
    static let textPrimary = Color("text-primary-color")
    static let textSecondary = Color("text-secondary-color")

    // Categorías
    static let transporte = Color("ctransporte-color")
    static let snacks = Color("csnacks-color")
    static let bebidas = Color("cbebidas-color")
    static let comidaFuera = Color("ccomida-color")
    static let otros = Color("cotros")
    
    // Color de categoria
    static let categoryColors: [Color] = [transporte, snacks, bebidas, comidaFuera, otros]
}


// Definición de de tamaños y pesos de elementos
enum AppTypography {
    static let totalAmount = Font.system(size: 34, weight: .bold)
    static let screenTitle = Font.system(size: 24, weight: .bold)
    static let sectionTitle = Font.system(size: 15, weight: .semibold)
    static let body = Font.system(size: 15, weight: .regular)
    static let caption = Font.system(size: 13, weight: .regular)
}

// Definición tamaño de separaciones (espaciado) y formas
enum AppLayout {
    static let screenPadding: CGFloat = 24
    static let sectionSpacing: CGFloat = 24
    static let cardSpacing: CGFloat = 12
    static let cardCornerRadius: CGFloat = 16
    static let cardPadding: CGFloat = 16
}
