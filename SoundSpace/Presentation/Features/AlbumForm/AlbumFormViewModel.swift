//
//  AlbumFormViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation
import Combine

final class AlbumFormViewModel: BaseViewModel {

    // MARK: - Form Fields

    @Published var title = ""
    @Published var artistName = ""
    @Published var genre = ""
    @Published var coverURL = ""
    @Published var releaseDate = Date()
    @Published var albumDescription = ""
    @Published var tracks: [TrackFormData] = []

    @Published var validationMessage: String?
    @Published var isSaving = false
    @Published var isSaved = false
    @Published var saveError: String?

    @Published var isDeleting: Bool = false
    @Published var isDeleted: Bool = false
    @Published var deleteError: String?
    // MARK: - Form Mode

    private let albumToEdit: Album?

    var isEditing: Bool {
        albumToEdit != nil
    }

    // MARK: - Initialization

    init(albumToEdit: Album? = nil) {

        self.albumToEdit = albumToEdit

        super.init()

        if let album = albumToEdit {

            title = album.title
            artistName = album.artist.name
            genre = album.genre
            coverURL = album.coverURL
            releaseDate = album.releaseDate
            albumDescription = album.description
            tracks = album.tracks
                .sorted{$0.trackNumber < $1.trackNumber}
                .map{track in
                    TrackFormData(
                        id: track.id,
                        title: track.title,
                        duration: String(track.duration)
                    )}

        }  else {
         tracks = [TrackFormData()]
        }

    }

    // MARK: - Track Management

    func addTrack() {
        tracks.append(TrackFormData())
    }

    func removeTrack(id: String) {
        tracks.removeAll { $0.id == id }
    }
    
    // MARK: - Form Validation

    func validateForm() -> Bool {

        if title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            validationMessage = "Ingresa el título del álbum."
            return false

        }

        if artistName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            validationMessage = "Ingresa el nombre del artista."
            return false

        }

        if genre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            validationMessage = "Ingresa el género del álbum."
            return false

        }

        if albumDescription.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            validationMessage = "Ingresa una descripción."
            return false

        }

        for (index, track) in tracks.enumerated() {

            if track.title.trimmingCharacters(
                in: .whitespacesAndNewlines
            ).isEmpty {

                validationMessage =
                    "Ingresa el título de la canción \(index + 1)."

                return false
            }

            guard let duration = Int(track.duration),
                  duration > 0 else {

                validationMessage =
                    "Ingresa una duración válida para la canción \(index + 1)."

                return false
            }
        }
        
        validationMessage = nil
        return true

    }

    // MARK: - Track Mapping

    private func buildTracks() -> [Track] {

        tracks.enumerated().compactMap { index, track in

            guard let duration = Int(track.duration),
                  duration > 0 else {
                return nil
            }

            return Track(
                id: track.id,
                title: track.title.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ),
                trackNumber: index + 1,
                duration: duration
            )
        }
    }
    
    // MARK: - Save Album

    @MainActor
    func saveAlbum(using albumCatalog: AlbumCatalogViewModel) async {

        guard validateForm() else {
            return
        }
        
        let albumTracks = buildTracks()

        isSaving = true
        isSaved = false
        saveError = nil

        defer {
            isSaving = false
        }

        do {

            if let album = albumToEdit {

                let updatedAlbum = Album(
                    id: album.id,
                    title: title,
                    artist: Artist(name: artistName),
                    coverURL: coverURL,
                    releaseDate: releaseDate,
                    genre: genre,
                    description: albumDescription,
                    tracks: albumTracks
                )

                try await albumCatalog.updateAlbum(updatedAlbum)

            } else {

                let newAlbum = AlbumDraft(
                    title: title,
                    artist: Artist(name: artistName),
                    coverURL: coverURL,
                    releaseDate: releaseDate,
                    genre: genre,
                    description: albumDescription,
                    tracks: albumTracks
                )

                _ = try await albumCatalog.createAlbum(newAlbum)

            }

            isSaved = true

        } catch {

            saveError = "No se pudo guardar el álbum. Inténtalo nuevamente."

        }

    }
    
    // MARK: - Delete Album
    
    @MainActor
    func deleteAlbum(using albumCatalog: AlbumCatalogViewModel) async {
        guard let albums = albumToEdit else {
            return
        }
        
        isDeleting = true
        isDeleted = false
        deleteError = nil
        
        
        defer {
            isDeleting = false
        }
        
        do {
            try await albumCatalog.deleteAlbum(id: albums.id)
            
            isDeleted = true
        } catch {
            deleteError = "No se pudo eliminar el album. Inténtalo nuevamente más tarde."
        }
    }
}
