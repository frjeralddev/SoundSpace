//
//  LocalCollectionsRepository.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


import Foundation

final class LocalCollectionsRepository: CollectionsRepository {

    // MARK: - Dependencies

    private let storage: UserDefaultsCollectionsStorage

    // MARK: - Initialization

    init(
        storage: UserDefaultsCollectionsStorage =
            UserDefaultsCollectionsStorage()
    ) {

        self.storage = storage
    }

    // MARK: - Get Collections

    func getCollections() throws -> [Collection] {

        try storage.read()
    }

    // MARK: - Create Collection

    func createCollection(name: String) throws {

        let validName = name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !validName.isEmpty else {

            throw CollectionError.invalidName
        }

        var collections = try storage.read()

        let newCollection = Collection(
            id: UUID().uuidString,
            name: validName,
            albumIds: [],
            updatedAt: Date()
        )

        collections.insert(
            newCollection,
            at: 0
        )

        try storage.save(collections: collections)
    }

    // MARK: - Update Collection

    func updateCollection(
        collection: Collection
    ) throws {

        let validName = collection.name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !validName.isEmpty else {

            throw CollectionError.invalidName
        }

        var collections = try storage.read()

        guard let index = collections.firstIndex(
            where: { $0.id == collection.id }
        ) else {

            throw CollectionError.notFound
        }

        var uniqueAlbumIds: [String] = []

        for albumId in collection.albumIds {

            if !uniqueAlbumIds.contains(albumId) {

                uniqueAlbumIds.append(albumId)
            }
        }

        collections[index] = Collection(
            id: collection.id,
            name: validName,
            albumIds: uniqueAlbumIds,
            updatedAt: Date()
        )

        try storage.save(collections: collections)
    }

    // MARK: - Delete Collection

    func deleteCollection(
        collectionId: String
    ) throws {

        var collections = try storage.read()

        collections.removeAll {

            $0.id == collectionId
        }

        try storage.save(collections: collections)
    }
}

// MARK: - Collection Errors

enum CollectionError: LocalizedError {

    case invalidName
    case notFound

    var errorDescription: String? {

        switch self {

        case .invalidName:

            return "El nombre de la colección no puede estar vacío."

        case .notFound:

            return "No se encontró la colección seleccionada."
        }
    }
}
