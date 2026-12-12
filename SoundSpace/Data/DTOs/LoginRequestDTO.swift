//
//  LoginRequestDTO.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

//{
//  "email": "ana@example.com", / String
//  "password": "secret123" / String
//}

import Foundation

struct LoginRequestDTO: Encodable {
    let email: String
    let password: String
}
