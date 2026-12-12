//
//  AlbumCatalogViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 21/11/26.
//


import Foundation
import Combine

@MainActor
final class AlbumCatalogViewModel: BaseViewModel {

    // MARK: - Published State

    @Published private(set) var albums: [Album] = []

    // MARK: - Dependencies

    private let getAlbumsUseCase: GetAlbumsUseCase
    private let createAlbumUseCase: CreateAlbumUseCase
    private let updateAlbumUseCase: UpdateAlbumUseCase
    private let deleteAlbumUseCase: DeleteAlbumUseCase

    // MARK: - Initialization

    init(
        getAlbumsUseCase: GetAlbumsUseCase = GetAlbumsUseCase(
            albumRepository: APIAlbumRepository()
        ),
        createAlbumUseCase: CreateAlbumUseCase = CreateAlbumUseCase(
            albumRepository: APIAlbumRepository()
        ),
        updateAlbumUseCase: UpdateAlbumUseCase = UpdateAlbumUseCase(
            albumRepository: APIAlbumRepository()
        ),
        deleteAlbumUseCase: DeleteAlbumUseCase = DeleteAlbumUseCase(
            albumRepository: APIAlbumRepository()
        )
        
    )
    {
        self.getAlbumsUseCase = getAlbumsUseCase
        self.createAlbumUseCase = createAlbumUseCase
        self.updateAlbumUseCase = updateAlbumUseCase
        self.deleteAlbumUseCase = deleteAlbumUseCase

        super.init()
    }
    
    // MARK: - Load Albums

//    func loadAlbums() {
//
//        Task {
//
//            isLoading = true
//            errorMessage = nil
//
//            defer {
//                isLoading = false
//            }
//
//            do {
//
//                albums = try await getAlbumsUseCase.execute()
//
//            } catch {
//
//                errorMessage = error.localizedDescription
//
//            }
//
//        }
//
//    }
    
    
    
    func loadAlbums() {
        Task {
//            print("🔵 GET: iniciando carga")

            isLoading = true
            errorMessage = nil

            defer {
                isLoading = false
//                print("🔵 GET: finalizó la carga")
            }

            do {
                let fetchedAlbums = try await getAlbumsUseCase.execute()

//                print("🔵 GET: recibidos \(fetchedAlbums.count) álbumes")
                albums = fetchedAlbums
//                print("🔵 GET: catálogo actualizado con \(albums.count) álbumes")

            } catch {
                errorMessage = error.localizedDescription
//                print("🔴 GET: error: \(error)")
            }
        }
    }

    
    // MARK: - Create Album

//    func createAlbum(_ draft: AlbumDraft) async throws -> Album {
//
//        let createdAlbum = try await createAlbumUseCase.execute(draft)
//
//        albums.append(createdAlbum)
//
//        return createdAlbum
//
//    }
    
    
    func createAlbum(_ draft: AlbumDraft) async throws -> Album {
//        print("🟣 INSTANCIA POST: \(ObjectIdentifier(self))")
//        print("🟡 POST: iniciando creación")

        let createdAlbum = try await createAlbumUseCase.execute(draft)

//        print("🟡 POST: recibido \(createdAlbum.title)")
//        print("🟡 POST: ID \(createdAlbum.id)")
//        print("🟡 POST: catálogo antes de agregar: \(albums.count)")

        albums.append(createdAlbum)

//        print("🟢 POST: catálogo después de agregar: \(albums.count)")

        return createdAlbum
    }


    // MARK: - Update Album

    func updateAlbum(_ album: Album) async throws {

        try await updateAlbumUseCase.execute(album)

        if let index = albums.firstIndex(where: { $0.id == album.id }) {

            albums[index] = album

        }
    }
    
    // MARK: - Delete Album

    func deleteAlbum(id : String) async throws {

        try await deleteAlbumUseCase.execute(id: id)
        
        albums.removeAll{ $0.id == id}
        
        }
    }
    

