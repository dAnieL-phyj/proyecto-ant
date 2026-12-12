//
//  apiFetch.swift
//  proyecto-ant
//
//  Created by Alumno on 7/11/26.
//

import Foundation

enum ApiError: Error {
    case http(Int)
    case sinConexion
    case respuestaInvalida
}

struct ApiFetch {
    let baseURL = URL(string: "https://evolucionistadev.com")!
    var tokenProvider: () -> String? = { nil }

    func send<Response: Decodable>(
        _ path: String,
        method: String = "GET",
        body: (any Encodable)? = nil,
        requiresAuth: Bool = false
    ) async throws -> Response {
        var request = URLRequest(url: baseURL.appendingPathComponent(path))
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try JSONEncoder().encode(body)
        }
        if requiresAuth, let token = tokenProvider() {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        let result: (Data, URLResponse)
        do {
            result = try await URLSession.shared.data(for: request)
        } catch {
            throw ApiError.sinConexion
        }

        guard let http = result.1 as? HTTPURLResponse else { throw ApiError.respuestaInvalida }
        guard (200..<300).contains(http.statusCode) else { throw ApiError.http(http.statusCode) }

        return try JSONDecoder().decode(Response.self, from: result.0)
    }
    
    func sendSinRespuesta(_ path: String, method: String, requiresAuth: Bool = false) async throws {
        var request = URLRequest(url: baseURL.appendingPathComponent(path))
        request.httpMethod = method
        if requiresAuth, let token = tokenProvider() {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        let result: (Data, URLResponse)
        do {
            result = try await URLSession.shared.data(for: request)
        } catch {
            throw ApiError.sinConexion
        }

        guard let http = result.1 as? HTTPURLResponse else { throw ApiError.respuestaInvalida }
        guard (200..<300).contains(http.statusCode) else { throw ApiError.http(http.statusCode) }
    }
}
