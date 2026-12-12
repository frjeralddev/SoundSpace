//
//  AlbumRequestDTO.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation

struct AlbumRequestDTO: Encodable {
    let type: String
    let title: String
    let genre: String
    let artist: ArtistDTO
    let coverURL: String
    let description: String
    let releaseDate: String
    let tracks: [TrackDTO]
}

//Encodable porque seran los datos que enviaremos al crear o actualizar un álbum.

