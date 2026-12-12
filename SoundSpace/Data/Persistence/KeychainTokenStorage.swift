//
//  KeychainTokenStorage.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//


import Foundation
import Security

enum KeychainTokenStorageError: Error {
    case unhandledStatus(OSStatus)
}

final class KeychainTokenStorage {

    private let service = Bundle.main.bundleIdentifier ?? "SoundSpace"
    private let account = "authToken"

    // Guardar el token
    func save(token: String) throws {
        let data = Data(token.utf8)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        let attributes: [String: Any] = [
            kSecValueData as String: data
        ]

        let status = SecItemUpdate(
            query as CFDictionary,
            attributes as CFDictionary
        )

        if status == errSecItemNotFound {
            var newItem = query
            newItem[kSecValueData as String] = data
            newItem[kSecAttrAccessible as String] =
                kSecAttrAccessibleWhenUnlockedThisDeviceOnly

            let addStatus = SecItemAdd(
                newItem as CFDictionary,
                nil
            )

            guard addStatus == errSecSuccess else {
                throw KeychainTokenStorageError.unhandledStatus(addStatus)
            }

        } else if status != errSecSuccess {
            throw KeychainTokenStorageError.unhandledStatus(status)
        }
    }

    // Recuperar el token
    func readToken() throws -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: CFTypeRef?

        let status = SecItemCopyMatching(
            query as CFDictionary,
            &result
        )

        if status == errSecItemNotFound {
            return nil
        }

        guard status == errSecSuccess,
              let data = result as? Data,
              let token = String(data: data, encoding: .utf8) else {
            throw KeychainTokenStorageError.unhandledStatus(status)
        }

        return token
    }

    // Eliminar el token
    func deleteToken() throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        let status = SecItemDelete(query as CFDictionary)

        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainTokenStorageError.unhandledStatus(status)
        }
    }
}
