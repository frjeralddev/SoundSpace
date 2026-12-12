//
//  UpdateCollectionUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


final class UpdateCollectionUseCase {

    private let collectionsRepository: any CollectionsRepository

    init(collectionsRepository: any CollectionsRepository) {

        self.collectionsRepository = collectionsRepository
    }

    func execute(collection: Collection) throws {

        try collectionsRepository.updateCollection(
            collection: collection
        )
    }
}
