//
//  DeleteCollectionUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


final class DeleteCollectionUseCase {

    private let collectionsRepository: any CollectionsRepository

    init(collectionsRepository: any CollectionsRepository) {

        self.collectionsRepository = collectionsRepository
    }

    func execute(collectionId: String) throws {

        try collectionsRepository.deleteCollection(
            collectionId: collectionId
        )
    }
}
