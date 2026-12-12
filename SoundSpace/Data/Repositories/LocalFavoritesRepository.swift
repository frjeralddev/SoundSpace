//
//  LocalFavoritesRepository.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


import Foundation

final class LocalFavoritesRepository: FavoritesRepository {

    // MARK: - Dependencies

    private let storage: UserDefaultsFavoritesStorage

    // MARK: - Initialization

    init(
        storage: UserDefaultsFavoritesStorage =
            UserDefaultsFavoritesStorage()
    ) {

        self.storage = storage
    }

    // MARK: - Get Favorites

    func getFavorites() -> FavoriteAlbums {

        FavoriteAlbums(
            albumIds: storage.read()
        )
    }

    // MARK: - Add Favorite

    func addFavorite(albumId: String) {

        var albumIds = storage.read()

        guard !albumIds.contains(albumId) else {

            return
        }

        albumIds.append(albumId)

        storage.save(albumIds: albumIds)
    }

    // MARK: - Remove Favorite

    func removeFavorite(albumId: String) {

        var albumIds = storage.read()

        albumIds.removeAll {

            $0 == albumId
        }

        storage.save(albumIds: albumIds)
    }
    
    // MARK: - Remove All Favorites
    
    func removeAllFavorites() {

        storage.save(albumIds: [])
    }
}
