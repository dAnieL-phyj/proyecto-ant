//
//  AuthRepository.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

protocol AuthRepository {
    func login(email: String, password: String) async throws -> Sesion
    func registrar(email: String, password: String) async throws -> Sesion
    func sesionActual() -> Sesion?
    func cerrarSesion()
}
