//
//  RemoteAlbumDataSource.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation

enum RemoteAlbumDataSourceError: Error {
    case invalidResponse
    case unsuccessfulStatusCode(Int)
    case missingToken
}

final class RemoteAlbumDataSource {
    
    //La URL del endpoint.
    private let baseURL = URL(string: "https://evolucionistadev.com")!
    //El token de autenticación que guardamos en Keychain.
    private let tokenStorage: KeychainTokenStorage

    init(tokenStorage: KeychainTokenStorage = KeychainTokenStorage()) {
        self.tokenStorage = tokenStorage
    }

    func getAlbums() async throws -> [APIRecordDTO<AlbumDTO>] {

        // 1. Recuperar el token guardado en Keychain
        guard let token = try? tokenStorage.readToken() else {
            throw RemoteAlbumDataSourceError.missingToken
        }

        // 2. Construir la URL
        let url = baseURL
            .appendingPathComponent("api")
            .appendingPathComponent("data")

        // 3. Configurar la solicitud HTTP
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )
        urlRequest.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )

        // 4. Ejecutar la solicitud
        let (data, response) = try await URLSession.shared.data(for: urlRequest)

        // 5. Comprobar la respuesta HTTP
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RemoteAlbumDataSourceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw RemoteAlbumDataSourceError.unsuccessfulStatusCode(
                httpResponse.statusCode
            )
        }

        
        // 6. Decodificar los registros recibidos
        return try JSONDecoder().decode(
            
            //1. Significa que esperamos recibir una lista de registros, cada uno con su id, payload, createdAt y updatedAt.
            [APIRecordDTO<AlbumDTO>].self,
            from: data
        )
    }
    
    func createAlbum(with requestDTO: AlbumRequestDTO) async throws -> APIRecordDTO<AlbumDTO> {

        guard let token = try? tokenStorage.readToken() else {
            throw RemoteAlbumDataSourceError.missingToken
        }

        let url = baseURL
            .appendingPathComponent("api")
            .appendingPathComponent("data")

        var urlRequest = URLRequest(url: url)

        urlRequest.httpMethod = "POST"

        urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")

        urlRequest.httpBody = try JSONEncoder().encode(requestDTO)

        let (data, response) = try await URLSession.shared.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RemoteAlbumDataSourceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw RemoteAlbumDataSourceError.unsuccessfulStatusCode(httpResponse.statusCode)
        }

        return try JSONDecoder().decode(APIRecordDTO<AlbumDTO>.self, from: data)
    }
    
    
    func updateAlbum(
        id: String,
        with requestDTO: AlbumRequestDTO
    ) async throws {

        guard let token = try? tokenStorage.readToken() else {
            throw RemoteAlbumDataSourceError.missingToken
        }

        let url = baseURL
            .appendingPathComponent("api")
            .appendingPathComponent("data")
            .appendingPathComponent(id)

        var urlRequest = URLRequest(url: url)

        urlRequest.httpMethod = "PUT"

        urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")

        urlRequest.httpBody = try JSONEncoder().encode(requestDTO)

        let (_, response) = try await URLSession.shared.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RemoteAlbumDataSourceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw RemoteAlbumDataSourceError.unsuccessfulStatusCode(httpResponse.statusCode)
        }
    }
 
    
    // MARK: - Eliminar álbum

    func deleteAlbum(id: String) async throws {

        guard let token = try? tokenStorage.readToken() else {
            throw RemoteAlbumDataSourceError.missingToken
        }

        let url = baseURL
            .appendingPathComponent("api")
            .appendingPathComponent("data")
            .appendingPathComponent(id)

        var urlRequest = URLRequest(url: url)

        urlRequest.httpMethod = "DELETE"

        urlRequest.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )

        let (_, response) = try await URLSession.shared.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RemoteAlbumDataSourceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw RemoteAlbumDataSourceError.unsuccessfulStatusCode(
                httpResponse.statusCode
            )
        }
    }
    
    
    
}
