//
//  CollectionsRepository.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

protocol CollectionsRepository {

    func getCollections() throws -> [Collection]

    func createCollection(name: String) throws

    func updateCollection(
        collection: Collection
    ) throws

    func deleteCollection(
        collectionId: String
    ) throws
}
