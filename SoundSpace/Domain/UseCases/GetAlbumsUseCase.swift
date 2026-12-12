//
//  GetAlbumsUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//


import Foundation

final class GetAlbumsUseCase {
    
    //Recibe un AlbumRepository.
    private let albumRepository: any AlbumRepository
    
    
    init(albumRepository: any AlbumRepository) {
        self.albumRepository = albumRepository
    }
    
    //Ejecuta su método getAlbums().
    
    func execute() async throws -> [Album] //Devuelve los álbumes obtenidos como entidades [Album].
    {
        try await albumRepository.getAlbums()
    }
}
