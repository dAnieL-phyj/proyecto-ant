//
//  AuthUseCases.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

enum AuthError: LocalizedError {
    case correoInvalido, contrasenaInvalida, credencialesInvalidas
    case correoYaRegistrado, datosInvalidos, sinConexion, desconocido

    var errorDescription: String? {
        switch self {
        case .correoInvalido: "Ingresa un correo válido."
        case .contrasenaInvalida: "La contraseña debe tener entre 8 y 72 caracteres."
        case .credencialesInvalidas: "Correo o contraseña incorrectos."
        case .correoYaRegistrado: "Ese correo ya está registrado."
        case .datosInvalidos: "Revisa tu correo y contraseña."
        case .sinConexion: "No hay conexión con el servidor."
        case .desconocido: "Ocurrió un error. Intenta de nuevo."
        }
    }
}

struct AuthUseCases {
    private let repository: AuthRepository

    init(repository: AuthRepository) {
        self.repository = repository
    }

    func login(email: String, password: String) async throws -> Sesion {
        let correo = try validar(email: email, password: password)
        return try await repository.login(email: correo, password: password)
    }

    func registrar(email: String, password: String) async throws -> Sesion {
        let correo = try validar(email: email, password: password)
        return try await repository.registrar(email: correo, password: password)
    }

    func sesionActual() -> Sesion? { repository.sesionActual() }
    func cerrarSesion() { repository.cerrarSesion() }

    private func validar(email: String, password: String) throws -> String {
        let correo = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard correo.contains("@"), correo.contains(".") else { throw AuthError.correoInvalido }
        guard (8...72).contains(password.count) else { throw AuthError.contrasenaInvalida }
        return correo
    }
}
