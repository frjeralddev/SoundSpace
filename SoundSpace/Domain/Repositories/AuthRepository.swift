//
//  AuthRepository.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

import Foundation

protocol AuthRepository {
    func login(email: String, password: String) async throws -> AuthSession
}
