//
//  AddToCollectionSheet.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct AddToCollectionSheet: View {

    // MARK: - Properties

    let album: Album

    @Environment(\.dismiss) private var dismiss

    @EnvironmentObject private var collections: CollectionsViewModel
    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel

    @State private var showCreateCollection = false
    @State private var operationError: String?

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            headerSection

            contentSection
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )

            if let operationError {

                ErrorMessageView(
                    message: operationError
                )
            }

            SecondaryButton(
                title: "Nueva colección",
                action: {

                    showCreateCollection = true
                },
                icon: "plus"
            )

            PrimaryButton(
                title: "Listo",
                action: {

                    dismiss()
                }
            )
        }
        .padding(20)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .background(AppColors.background)
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .sheet(
            isPresented: $showCreateCollection
        ) {

            CreateCollectionSheet()
                .environmentObject(collections)
        }
    }

    // MARK: - Header Section

    private var headerSection: some View {

        VStack(alignment: .leading, spacing: 6) {

            Text("Agregar a colección")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.foreground)

            Text(album.title)
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
        }
    }

    // MARK: - Content Section

    @ViewBuilder
    private var contentSection: some View {

        if let errorMessage = collections.errorMessage,
           collections.collections.isEmpty {

            VStack(spacing: 16) {

                ErrorMessageView(message: errorMessage)

                PrimaryButton(
                    title: "Intentar nuevamente",
                    action: {
                        collections.loadCollections()
                    }
                )
            }

        } else if collections.collections.isEmpty {

            EmptyStateView(
                icon: "books.vertical",
                title: "Sin colecciones",
                message: "Crea una colección para guardar este álbum."
            )

        } else {

            ScrollView(showsIndicators: false) {

                LazyVStack(spacing: 12) {

                    ForEach(collections.collections) { collection in

                        collectionRow(
                            collection: collection
                        )
                    }
                }
            }
        }
    }

    // MARK: - Collection Row

    private func collectionRow(
        collection: Collection
    ) -> some View {

        let containsAlbum = collection.albumIds.contains(
            album.id
        )

        return Button {

            toggleCollection(
                collectionId: collection.id
            )

        } label: {

            HStack(spacing: 12) {

                CollectionRowView(
                    title: collection.name,
                    albumCount: collection.albumIds.count,
                    coverURL: collectionCover(
                        for: collection
                    ),
                    showChevron: false
                )

                Image(
                    systemName: containsAlbum
                        ? "checkmark.circle.fill"
                        : "plus.circle"
                )
                .font(.system(size: 24))
                .foregroundStyle(
                    containsAlbum
                        ? AppColors.accent
                        : AppColors.mutedForeground
                )
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            containsAlbum
                ? "Quitar de \(collection.name)"
                : "Agregar a \(collection.name)"
        )
    }

    // MARK: - Collection Cover

    private func collectionCover(
        for collection: Collection
    ) -> String? {

        for albumId in collection.albumIds {

            if let album = albumCatalog.albums.first(
                where: { $0.id == albumId }
            ), !album.coverURL.isEmpty {

                return album.coverURL
            }
        }

        return nil
    }

    // MARK: - Collection Actions

    private func toggleCollection(
        collectionId: String
    ) {

        operationError = nil

        let success: Bool

        if collections.containsAlbum(
            albumId: album.id,
            collectionId: collectionId
        ) {

            success = collections.removeAlbum(
                albumId: album.id,
                collectionId: collectionId
            )

        } else {

            success = collections.addAlbum(
                albumId: album.id,
                collectionId: collectionId
            )
        }

        if !success {

            operationError = collections.errorMessage
                ?? "No se pudo modificar la colección."
        }
    }
}

// MARK: - Preview

#Preview("Add To Collection") {

    AddToCollectionSheet(
        album: Album(
            id: "preview-album",
            title: "Barrio Estación",
            artist: Artist(name: "Los Bunkers"),
            coverURL: "Album1",
            releaseDate: Date(),
            genre: "Rock",
            description: "Álbum de ejemplo.",
            tracks: []
        )
    )
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(
        CollectionsViewModel(
            collectionsRepository: LocalCollectionsRepository(
                storage: UserDefaultsCollectionsStorage(
                    userDefaults: UserDefaults(
                        suiteName: "SoundSpace.Preview.Collections"
                    )!
                )
            )
        )
    )
}
