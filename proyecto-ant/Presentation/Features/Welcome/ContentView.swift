//
//  ContentView.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(AppContainer.self) private var container

    var body: some View {
        if container.sesion != nil {
            MainTabView()
        } else {
            LoginView(viewModel: container.makeLoginViewModel())
        }
    }
}

#Preview {
    ContentView()
        .environment(AppContainer())
}
