//
//  FavoritesRepository.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


protocol FavoritesRepository {

    func getFavorites() -> FavoriteAlbums

    func addFavorite(albumId: String)

    func removeFavorite(albumId: String)
    
    func removeAllFavorites()
}
