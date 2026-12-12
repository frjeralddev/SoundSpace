//
//  CollectionsViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import Foundation
import Combine

@MainActor
final class CollectionsViewModel: BaseViewModel {

    // MARK: - Published State

    @Published private(set) var collections: [Collection] = []

    // MARK: - Dependencies

    private let getCollectionsUseCase: GetCollectionsUseCase
    private let createCollectionUseCase: CreateCollectionUseCase
    private let updateCollectionUseCase: UpdateCollectionUseCase
    private let deleteCollectionUseCase: DeleteCollectionUseCase

    // MARK: - Initialization

    init(
        collectionsRepository: any CollectionsRepository =
            LocalCollectionsRepository()
    ) {

        self.getCollectionsUseCase = GetCollectionsUseCase(
            collectionsRepository: collectionsRepository
        )

        self.createCollectionUseCase = CreateCollectionUseCase(
            collectionsRepository: collectionsRepository
        )

        self.updateCollectionUseCase = UpdateCollectionUseCase(
            collectionsRepository: collectionsRepository
        )

        self.deleteCollectionUseCase = DeleteCollectionUseCase(
            collectionsRepository: collectionsRepository
        )

        super.init()

        loadCollections()
    }

    // MARK: - Load Collections

    func loadCollections() {

        performOperation {
            collections = try getCollectionsUseCase.execute()
        }
    }

    // MARK: - Get Collection

    func collection(collectionId: String) -> Collection? {

        collections.first {
            $0.id == collectionId
        }
    }

    // MARK: - Create Collection

    @discardableResult
    func createCollection(name: String) -> Bool {

        performOperation {

            try createCollectionUseCase.execute(
                name: name
            )

            collections = try getCollectionsUseCase.execute()
        }
    }

    // MARK: - Rename Collection

    @discardableResult
    func renameCollection(
        collectionId: String,
        name: String
    ) -> Bool {

        guard let currentCollection = collection(
            collectionId: collectionId
        ) else {

            errorMessage = "No se encontró la colección."
            return false
        }

        let updatedCollection = Collection(
            id: currentCollection.id,
            name: name,
            albumIds: currentCollection.albumIds
        )

        return updateCollection(updatedCollection)
    }

    // MARK: - Check Album

    func containsAlbum(
        albumId: String,
        collectionId: String
    ) -> Bool {

        collection(
            collectionId: collectionId
        )?.albumIds.contains(albumId) ?? false
    }

    // MARK: - Add Album

    @discardableResult
    func addAlbum(
        albumId: String,
        collectionId: String
    ) -> Bool {

        guard let currentCollection = collection(
            collectionId: collectionId
        ) else {

            errorMessage = "No se encontró la colección."
            return false
        }

        guard !currentCollection.albumIds.contains(albumId) else {

            return true
        }

        let updatedCollection = Collection(
            id: currentCollection.id,
            name: currentCollection.name,
            albumIds: currentCollection.albumIds + [albumId]
        )

        return updateCollection(updatedCollection)
    }

    // MARK: - Remove Album

    @discardableResult
    func removeAlbum(
        albumId: String,
        collectionId: String
    ) -> Bool {

        guard let currentCollection = collection(
            collectionId: collectionId
        ) else {

            errorMessage = "No se encontró la colección."
            return false
        }

        let updatedCollection = Collection(
            id: currentCollection.id,
            name: currentCollection.name,
            albumIds: currentCollection.albumIds.filter {
                $0 != albumId
            }
        )

        return updateCollection(updatedCollection)
    }

    // MARK: - Clear Collection

    @discardableResult
    func clearCollection(collectionId: String) -> Bool {

        guard let currentCollection = collection(
            collectionId: collectionId
        ) else {

            errorMessage = "No se encontró la colección."
            return false
        }

        let updatedCollection = Collection(
            id: currentCollection.id,
            name: currentCollection.name,
            albumIds: []
        )

        return updateCollection(updatedCollection)
    }

    // MARK: - Delete Collection

    @discardableResult
    func deleteCollection(collectionId: String) -> Bool {

        performOperation {

            try deleteCollectionUseCase.execute(
                collectionId: collectionId
            )

            collections = try getCollectionsUseCase.execute()
        }
    }

    // MARK: - Update Collection

    private func updateCollection(
        _ collection: Collection
    ) -> Bool {

        performOperation {

            try updateCollectionUseCase.execute(
                collection: collection
            )

            collections = try getCollectionsUseCase.execute()
        }
    }

    // MARK: - Error Handling

    @discardableResult
    private func performOperation(
        _ operation: () throws -> Void
    ) -> Bool {

        errorMessage = nil

        do {

            try operation()

            return true

        } catch {

            errorMessage = error.localizedDescription

            return false
        }
    }
}
