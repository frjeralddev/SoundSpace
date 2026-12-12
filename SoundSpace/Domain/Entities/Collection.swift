//
//  Collection.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//
import Foundation

struct Collection: Identifiable, Codable {

    let id: String
    let name: String
    let albumIds: [String]
    let updatedAt: Date?

    init(
        id: String,
        name: String,
        albumIds: [String],
        updatedAt: Date? = nil
    ) {

        self.id = id
        self.name = name
        self.albumIds = albumIds
        self.updatedAt = updatedAt
    }
}
