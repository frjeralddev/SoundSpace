//
//  RemoveAllFavoritesUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


final class RemoveAllFavoritesUseCase {

    private let favoritesRepository: any FavoritesRepository

    init(favoritesRepository: any FavoritesRepository) {

        self.favoritesRepository = favoritesRepository
    }

    func execute() {

        favoritesRepository.removeAllFavorites()
    }
}
