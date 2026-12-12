//
//  AppContainer.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class AppContainer {
    let authUseCases: AuthUseCases
    let gastoUseCases: GastoUseCases
    var sesion: Sesion?

    init() {
        let storage = SesionStorage()
        let api = ApiFetch(tokenProvider: { storage.leer()?.token })

        let authRepository = AuthRepositoryImpl(api: api, storage: storage)
        let useCases = AuthUseCases(repository: authRepository)

        self.authUseCases = useCases
        self.gastoUseCases = GastoUseCases(repository: GastoRepositoryImpl(api: api))
        self.sesion = useCases.sesionActual()
    }

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(authUseCases: authUseCases) { [weak self] sesion in
            self?.sesion = sesion
        }
    }

    func makeHistorialViewModel() -> HistorialViewModel {
        HistorialViewModel(gastoUseCases: gastoUseCases) { [weak self] in
            self?.cerrarSesion()
        }
    }

    func makeRegistroViewModel() -> RegistroViewModel {
        RegistroViewModel(gastoUseCases: gastoUseCases) { [weak self] in
            self?.cerrarSesion()
        }
    }
    
    func makeDetalleCategoriaViewModel(categoriaOrden: Int) -> DetalleCategoriaViewModel {
        DetalleCategoriaViewModel(categoriaOrden: categoriaOrden, gastoUseCases: gastoUseCases) { [weak self] in
            self?.cerrarSesion()
        }
    }
    
    func makeResumenViewModel() -> ResumenViewModel {
        ResumenViewModel(gastoUseCases: gastoUseCases) { [weak self] in
            self?.cerrarSesion()
        }
    }
    
    func cerrarSesion() {
        authUseCases.cerrarSesion()
        sesion = nil
    }
}
