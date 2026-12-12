//
//  AlbumDTO.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation

struct AlbumDTO: Decodable {
    let type: String
    let title: String
    let genre: String
    let artist: ArtistDTO
    let coverURL: String
    let description: String
    let releaseDate: String
    let tracks: [TrackDTO]
}


// todos los datos que tiene que traer el album de la api/payload decodable porque tenemos que convertirlos

struct ArtistDTO: Codable {
    let name: String
}

struct TrackDTO: Codable {
    let id: String
    let title: String
    let duration: Int
    let trackNumber: Int
}
