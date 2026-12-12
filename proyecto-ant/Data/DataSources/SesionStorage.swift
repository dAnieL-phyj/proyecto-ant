//
//  SesionStorage.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation
import Security

struct SesionStorage {
    private let service = "proyecto-ant"
    private let account = "sesion"

    private var baseQuery: [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: account]
    }

    func guardar(_ sesion: Sesion) {
        guard let data = try? JSONEncoder().encode(sesion) else { return }
        borrar()
        var query = baseQuery
        query[kSecValueData as String] = data
        SecItemAdd(query as CFDictionary, nil)
    }

    func leer() -> Sesion? {
        var query = baseQuery
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        var item: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
              let data = item as? Data else { return nil }
        return try? JSONDecoder().decode(Sesion.self, from: data)
    }

    func borrar() {
        SecItemDelete(baseQuery as CFDictionary)
    }
}
