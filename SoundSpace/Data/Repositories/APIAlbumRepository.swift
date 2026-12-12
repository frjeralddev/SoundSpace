import Foundation

enum APIAlbumRepositoryError: Error {
    case invalidReleaseDate(String)
}

final class APIAlbumRepository: AlbumRepository {

    private let remoteDataSource: RemoteAlbumDataSource

    init(remoteDataSource: RemoteAlbumDataSource = RemoteAlbumDataSource()) {
        self.remoteDataSource = remoteDataSource
    }

    // MARK: - Obtener álbumes

    func getAlbums() async throws -> [Album] {

        let records = try await remoteDataSource.getAlbums()

        return try records.compactMap { record in

            guard record.payload.type == "album" else {
                return nil
            }

            return try mapToDomain(record)
        }
    }

    // MARK: - Crear álbum

    func createAlbum(_ album: AlbumDraft) async throws -> Album {

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")

        let requestDTO = AlbumRequestDTO(
            type: "album",
            title: album.title,
            genre: album.genre,
            artist: ArtistDTO(name: album.artist.name),
            coverURL: album.coverURL,
            description: album.description,
            releaseDate: dateFormatter.string(from: album.releaseDate),
            tracks: album.tracks.map { track in
                TrackDTO(
                    id: track.id,
                    title: track.title,
                    duration: track.duration,
                    trackNumber: track.trackNumber
                )
            }
        )

        let createdRecord = try await remoteDataSource.createAlbum(
            with: requestDTO
        )

        return try mapToDomain(createdRecord)
    }

    // MARK: - Actualizar álbum

    func updateAlbum(_ album: Album) async throws {

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")

        let requestDTO = AlbumRequestDTO(
            type: "album",
            title: album.title,
            genre: album.genre,
            artist: ArtistDTO(name: album.artist.name),
            coverURL: album.coverURL,
            description: album.description,
            releaseDate: dateFormatter.string(from: album.releaseDate),
            tracks: album.tracks.map { track in
                TrackDTO(
                    id: track.id,
                    title: track.title,
                    duration: track.duration,
                    trackNumber: track.trackNumber
                )
            }
        )

        try await remoteDataSource.updateAlbum(
            id: album.id,
            with: requestDTO
        )
    }
    
    
    // MARK: - Eliminar álbum

    func deleteAlbum(id: String) async throws {
        try await remoteDataSource.deleteAlbum(id: id)
    }
    
    
    // MARK: - Convertir DTO a entidad Domain

    private func mapToDomain(
        _ record: APIRecordDTO<AlbumDTO>
    ) throws -> Album {

        let albumDTO = record.payload

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")

        guard let releaseDate = dateFormatter.date(
            from: albumDTO.releaseDate
        ) else {
            throw APIAlbumRepositoryError.invalidReleaseDate(
                albumDTO.releaseDate
            )
        }

        return Album(
            id: record.id,
            title: albumDTO.title,
            artist: Artist(name: albumDTO.artist.name),
            coverURL: albumDTO.coverURL,
            releaseDate: releaseDate,
            genre: albumDTO.genre,
            description: albumDTO.description,
            tracks: albumDTO.tracks.map { trackDTO in
                Track(
                    id: trackDTO.id,
                    title: trackDTO.title,
                    trackNumber: trackDTO.trackNumber,
                    duration: trackDTO.duration
                )
            }
        )
    }
}
