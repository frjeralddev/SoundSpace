//
//  APIAuthRepository.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

import Foundation

final class APIAuthRepository: AuthRepository { //Le decimos que use el contrato de AuthRepository de Domain

    private let remoteAuthDataSource: RemoteAuthDataSource //Permite utilizar el componente encargado de comunicarse con la API.
    private let keychainTokenStorage: KeychainTokenStorage//el repositorio conoce el componente que almacena el token.
    

    init(remoteAuthDataSource: RemoteAuthDataSource = RemoteAuthDataSource(),
         keychainTokenStorage: KeychainTokenStorage = KeychainTokenStorage()
    ) {
        self.remoteAuthDataSource = remoteAuthDataSource
        self.keychainTokenStorage = keychainTokenStorage
    }

    func login(email: String, password: String) async throws -> AuthSession {

        //Preparamos el DTO de solicitud
        let requestDTO = LoginRequestDTO(
            email: email,
            password: password
        )
        
        //Llamamos al Data Source

        let responseDTO = try await remoteAuthDataSource.login(
            with: requestDTO
        )
        
    
        //Convertimos el DTO en una entidad Domain
        let authSession = AuthSession(
            token: responseDTO.token,
            tokenType: responseDTO.tokenType,
            userId: responseDTO.userId,
            email: responseDTO.email
        )

        try keychainTokenStorage.save(token: authSession.token)
        return authSession
    }
}
