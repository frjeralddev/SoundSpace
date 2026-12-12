//
//  CreateCollectionUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


final class CreateCollectionUseCase {

    private let collectionsRepository: any CollectionsRepository

    init(collectionsRepository: any CollectionsRepository) {

        self.collectionsRepository = collectionsRepository
    }

    func execute(name: String) throws {

        try collectionsRepository.createCollection(
            name: name
        )
    }
}
