//
//  RemoveFavoriteUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

final class RemoveFavoriteUseCase {

    private let favoritesRepository: any FavoritesRepository

    init(favoritesRepository: any FavoritesRepository) {

        self.favoritesRepository = favoritesRepository
    }

    func execute(albumId: String) {

        favoritesRepository.removeFavorite(
            albumId: albumId
        )
    }
}
