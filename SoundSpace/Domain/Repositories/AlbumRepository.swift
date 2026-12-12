//
//  AlbumRepository.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//

import Foundation

protocol AlbumRepository {
    func getAlbums() async throws -> [Album]

    func createAlbum(_ album: AlbumDraft) async throws -> Album

    func updateAlbum(_ album: Album) async throws
    
    func deleteAlbum(id: String) async throws

}
