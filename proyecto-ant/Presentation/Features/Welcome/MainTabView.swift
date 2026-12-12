//
//  MainTabView.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//


import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(AppContainer.self) private var container

    var body: some View {
        TabView {
            RegistroRapidoView(viewModel: container.makeRegistroViewModel())
                .tabItem { Label("Registro", systemImage: "plus.circle.fill") }

            HistorialView(viewModel: container.makeHistorialViewModel())
                .tabItem { Label("Historial", systemImage: "clock.fill") }

            ResumenView(viewModel: container.makeResumenViewModel())
                .tabItem { Label("Resumen", systemImage: "chart.bar.fill") }

            AjustesView()
                .tabItem { Label("Ajustes", systemImage: "gearshape.fill") }
        }
        .tint(AppColor.orangePrimary)
    }
}

