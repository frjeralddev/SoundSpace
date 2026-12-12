//
//  DeleteAlbumUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//

import Foundation

final class DeleteAlbumUseCase {

    private let albumRepository: any AlbumRepository

    init(albumRepository: any AlbumRepository) {
        self.albumRepository = albumRepository
    }

    func execute(id: String) async throws {
        try await albumRepository.deleteAlbum(id: id)
    }
}
