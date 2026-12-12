//
//  FavoritesViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import Foundation
import Combine

@MainActor
final class FavoritesViewModel: BaseViewModel {

    // MARK: - Published State

    @Published private(set) var favoriteAlbumIds: [String] = []

    // MARK: - Dependencies

    private let getFavoritesUseCase: GetFavoritesUseCase
    private let addFavoriteUseCase: AddFavoriteUseCase
    private let removeFavoriteUseCase: RemoveFavoriteUseCase
    private let removeAllFavoritesUseCase: RemoveAllFavoritesUseCase

    // MARK: - Initialization

    init(
        favoritesRepository: any FavoritesRepository =
            LocalFavoritesRepository()
    ) {

        self.getFavoritesUseCase = GetFavoritesUseCase(
            favoritesRepository: favoritesRepository
        )

        self.addFavoriteUseCase = AddFavoriteUseCase(
            favoritesRepository: favoritesRepository
        )

        self.removeFavoriteUseCase = RemoveFavoriteUseCase(
            favoritesRepository: favoritesRepository
        )

        self.removeAllFavoritesUseCase = RemoveAllFavoritesUseCase(
            favoritesRepository: favoritesRepository
        )
        super.init()

        loadFavorites()
    }

    // MARK: - Load Favorites

    func loadFavorites() {

        favoriteAlbumIds = getFavoritesUseCase
            .execute()
            .albumIds
    }

    // MARK: - Check Favorite

    func isFavorite(albumId: String) -> Bool {

        favoriteAlbumIds.contains(albumId)
    }

    // MARK: - Add Favorite

    func addFavorite(albumId: String) {

        addFavoriteUseCase.execute(albumId: albumId)

        loadFavorites()
    }

    // MARK: - Remove Favorite

    func removeFavorite(albumId: String) {

        removeFavoriteUseCase.execute(albumId: albumId)

        loadFavorites()
    }

    // MARK: - Toggle Favorite

    func toggleFavorite(albumId: String) {

        if isFavorite(albumId: albumId) {

            removeFavorite(albumId: albumId)

        } else {

            addFavorite(albumId: albumId)
        }
    }
    // MARK: - Remove All Favorites

    func removeAllFavorites() {

        removeAllFavoritesUseCase.execute()

        loadFavorites()
    }
}
