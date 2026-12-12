//
//  AuthDTO.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

struct CredencialesDTO: Encodable {
    let email: String
    let password: String
}

struct SesionDTO: Decodable {
    let token: String
    let tokenType: String
    let userId: String
    let email: String

    func toDomain() -> Sesion {
        Sesion(token: token, userId: userId, email: email)
    }
}
