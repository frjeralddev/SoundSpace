//
//  UserDefaultsCollectionsStorage.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import Foundation

final class UserDefaultsCollectionsStorage {

    // MARK: - Properties

    private let userDefaults: UserDefaults

    private let storageKey = "soundspace.collections"

    // MARK: - Initialization

    init(userDefaults: UserDefaults = .standard) {

        self.userDefaults = userDefaults
    }

    // MARK: - Save Collections

    func save(collections: [Collection]) throws {

        let encoder = JSONEncoder()

        let data = try encoder.encode(collections)

        userDefaults.set(
            data,
            forKey: storageKey
        )
    }

    // MARK: - Read Collections

    func read() throws -> [Collection] {

        guard let data = userDefaults.data(
            forKey: storageKey
        ) else {

            return []
        }

        let decoder = JSONDecoder()

        return try decoder.decode(
            [Collection].self,
            from: data
        )
    }
}
