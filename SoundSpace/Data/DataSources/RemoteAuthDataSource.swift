//
//  RemoteAuthDataSource.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

import Foundation

enum RemoteAuthDataSourceError: Error {
    case invalidResponse
    case unsuccessfulStatusCode(Int)
}

final class RemoteAuthDataSource {

    //Url
    private let baseURL = URL(string: "https://evolucionistadev.com")!

    
    //LoginRequestDTO es LoginRequestDTO en JSON
    func login(with requestDTO: LoginRequestDTO) async throws -> LoginResponseDTO {

        let url = baseURL
            .appendingPathComponent("api")
            .appendingPathComponent("auth")
            .appendingPathComponent("login")

        //Establecemos el metodo post
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"

        //configuramos el encabezado JSON   
        urlRequest.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        //JSONEncoder convierte LoginRequestDTO en JSON
        urlRequest.httpBody = try JSONEncoder().encode(requestDTO)
        
        //Enviamos la petición URLSession.shared.data(for: urlRequest)
        let (data, response) = try await URLSession.shared.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RemoteAuthDataSourceError.invalidResponse
        }

        //Verificamos que sea HTTP y que el código de estado esté entre 200 y 299.
        guard (200...299).contains(httpResponse.statusCode) else {
            throw RemoteAuthDataSourceError.unsuccessfulStatusCode(
                httpResponse.statusCode
            )
        }

        
        //Devolvemos el resultado
        return try JSONDecoder().decode(LoginResponseDTO.self, from: data)
    }
}
