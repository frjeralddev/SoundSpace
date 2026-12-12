//
//  AddFavoriteUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

final class AddFavoriteUseCase {

    private let favoritesRepository: any FavoritesRepository

    init(favoritesRepository: any FavoritesRepository) {

        self.favoritesRepository = favoritesRepository
    }

    func execute(albumId: String) {

        favoritesRepository.addFavorite(
            albumId: albumId
        )
    }
}
