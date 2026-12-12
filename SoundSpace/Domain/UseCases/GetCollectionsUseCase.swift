//
//  GetCollectionsUseCase.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


final class GetCollectionsUseCase {

    private let collectionsRepository: any CollectionsRepository

    init(collectionsRepository: any CollectionsRepository) {

        self.collectionsRepository = collectionsRepository
    }

    func execute() throws -> [Collection] {

        try collectionsRepository.getCollections()
    }
}
