//
//  UpdateAlbumUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//

import Foundation

final class UpdateAlbumUseCase {

    private let albumRepository: any AlbumRepository

    init(albumRepository: any AlbumRepository) {
        self.albumRepository = albumRepository
    }

    func execute(_ album: Album) async throws {
        try await albumRepository.updateAlbum(album)
    }
}
