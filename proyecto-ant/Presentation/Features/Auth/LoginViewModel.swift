
import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var email = ""
    var password = ""
    var cargando = false
    var mensajeError: String?

    private let authUseCases: AuthUseCases
    private let onSesionIniciada: (Sesion) -> Void

    init(authUseCases: AuthUseCases, onSesionIniciada: @escaping (Sesion) -> Void) {
        self.authUseCases = authUseCases
        self.onSesionIniciada = onSesionIniciada
    }

    func iniciarSesion() async {
        await ejecutar { try await self.authUseCases.login(email: self.email, password: self.password) }
    }

    func crearCuenta() async {
        await ejecutar { try await self.authUseCases.registrar(email: self.email, password: self.password) }
    }

    private func ejecutar(_ accion: () async throws -> Sesion) async {
        cargando = true
        mensajeError = nil
        defer { cargando = false }
        do {
            onSesionIniciada(try await accion())
        } catch {
            mensajeError = (error as? LocalizedError)?.errorDescription ?? "Ocurrió un error. Intenta de nuevo."
        }
    }
}
