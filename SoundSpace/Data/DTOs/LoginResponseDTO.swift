//
//  LoginResponseDTO.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

// La respuesta de la API 
//{
//  "token": "string",
//  "tokenType": "Bearer",
//  "userId": "76BFbAd0-f7dB-0FFD-f9eE-0257E247dBf7",
//  "email": "string"
//}
//


import Foundation

struct LoginResponseDTO: Decodable {
    let token: String
    let tokenType: String
    let userId: String
    let email: String
}
