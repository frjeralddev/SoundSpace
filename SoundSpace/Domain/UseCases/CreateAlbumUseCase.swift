//
//  CreateAlbumUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//

import Foundation

final class CreateAlbumUseCase {

    private let albumRepository: any AlbumRepository

    init(albumRepository: any AlbumRepository) {
        self.albumRepository = albumRepository
    }

    func execute(_ album: AlbumDraft) async throws -> Album {
        try await albumRepository.createAlbum(album)
    }
}
