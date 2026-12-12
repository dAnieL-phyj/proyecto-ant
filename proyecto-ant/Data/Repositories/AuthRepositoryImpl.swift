//
//  AuthRepositoryImpl.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

final class AuthRepositoryImpl: AuthRepository {
    private let api: ApiFetch
    private let storage: SesionStorage

    init(api: ApiFetch, storage: SesionStorage) {
        self.api = api
        self.storage = storage
    }

    func login(email: String, password: String) async throws -> Sesion {
        try await autenticar(path: "api/auth/login", email: email, password: password)
    }

    func registrar(email: String, password: String) async throws -> Sesion {
        try await autenticar(path: "api/auth/register", email: email, password: password)
    }

    func sesionActual() -> Sesion? { storage.leer() }
    func cerrarSesion() { storage.borrar() }

    private func autenticar(path: String, email: String, password: String) async throws -> Sesion {
        do {
            let dto: SesionDTO = try await api.send(
                path,
                method: "POST",
                body: CredencialesDTO(email: email, password: password)
            )
            let sesion = dto.toDomain()
            storage.guardar(sesion)
            return sesion
        } catch ApiError.http(let codigo) {
            switch codigo {
            case 400: throw AuthError.datosInvalidos
            case 401: throw AuthError.credencialesInvalidas
            case 409: throw AuthError.correoYaRegistrado
            default: throw AuthError.desconocido
            }
        } catch ApiError.sinConexion {
            throw AuthError.sinConexion
        }
    }
}
