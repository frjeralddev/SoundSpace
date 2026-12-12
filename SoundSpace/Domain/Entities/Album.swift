
//
//  Album.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import Foundation

struct Album: Identifiable {
    let id: String
    let title: String
    let artist: Artist
    let coverURL: String
    let releaseDate: Date
    let genre: String
    let description: String
    let tracks: [Track]
}

