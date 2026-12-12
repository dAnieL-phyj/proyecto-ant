//
//  proyecto_antApp.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI
import SwiftData

@main
struct proyecto_antApp: App {
    @State private var container = AppContainer()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Categoria.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    init() {
        CategoriaSeed.crearCategoriasPorDefecto(context: sharedModelContainer.mainContext)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(container)
        }
        .modelContainer(sharedModelContainer)
    }
}
