//
//  UserDefaultsFavoritesStorage.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import Foundation

final class UserDefaultsFavoritesStorage {

    // MARK: - Properties

    private let userDefaults: UserDefaults

    private let storageKey = "soundspace.favoriteAlbumIds"

    // MARK: - Initialization

    init(userDefaults: UserDefaults = .standard) {

        self.userDefaults = userDefaults
    }

    // MARK: - Save Favorites

    func save(albumIds: [String]) {

        userDefaults.set(
            albumIds,
            forKey: storageKey
        )
    }

    // MARK: - Read Favorites

    func read() -> [String] {

        userDefaults.stringArray(
            forKey: storageKey
        ) ?? []
    }
}
