//
//  LibraryView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI
struct LibraryView: View {
    
    // MARK: - Properties

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel

    @EnvironmentObject private var collections: CollectionsViewModel

    @State private var showCreateCollection = false
    @State private var collectionToDelete: Collection?
    @State private var showDeleteConfirmation = false
    @State private var deletionError: String?

    // MARK: - Body
    var onExplore: () -> Void = {}
    
    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            headerSection

            contentSection
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .background(AppColors.background)
        
        .alert(
            "¿Eliminar colección?",
            isPresented: $showDeleteConfirmation
        ) {

            Button("Cancelar", role: .cancel) {

                collectionToDelete = nil
            }

            Button("Eliminar", role: .destructive) {

                deleteCollection()
            }

        } message: {

            Text(
                "Se eliminará la colección \(collectionToDelete?.name ?? ""). Los álbumes permanecerán en el catálogo y en tus favoritos."
            )
        }
        .alert(
            "Error",
            isPresented: Binding(
                get: {
                    deletionError != nil
                },
                set: { isPresented in

                    if !isPresented {
                        deletionError = nil
                    }
                }
            )
        ) {

            Button("Aceptar", role: .cancel) {}

        } message: {

            Text(deletionError ?? "")
        }

        .sheet(
            isPresented: $showCreateCollection
        ) {

            CreateCollectionSheet()
                .environmentObject(collections)
        }
        .onAppear {

            collections.loadCollections()

            if collections.collections.contains(
                where: { !$0.albumIds.isEmpty }
            ) &&
                albumCatalog.albums.isEmpty &&
                !albumCatalog.isLoading {

                albumCatalog.loadAlbums()
            }
        }
    }

    // MARK: - Header Section

    private var headerSection: some View {

        HStack {

            Text("Biblioteca")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.foreground)

            Spacer()

            PrimaryButton(
                title: "Nueva",
                action: {

                    showCreateCollection = true
                },
                icon: "plus",
                expands: false
            )
        }
    }

    // MARK: - Content Section

    @ViewBuilder
    private var contentSection: some View {

        if let errorMessage = collections.errorMessage {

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
                message: "Organiza tus álbumes favoritos en tus propias colecciones.",
                actionTitle: "Crear colección",
                action: {

                    showCreateCollection = true
                }
            )

        } else {

            collectionsSection
        }
    }


    
    // MARK: - Collections Section

    private var collectionsSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVStack(spacing: 12) {

                ForEach(collections.collections) { collection in

                    NavigationLink {

                        CollectionDetailView(
                            collectionId: collection.id,
                            onExplore: onExplore
                        )

                    } label: {

                        CollectionRowView(
                            title: collection.name,
                            albumCount: collection.albumIds.count,
                            coverURL: collectionCover(
                                for: collection
                            )
                        )
                    }
                    .buttonStyle(.plain)
                    .contextMenu {

                        Button(role: .destructive) {

                            collectionToDelete = collection
                            showDeleteConfirmation = true

                        } label: {

                            Label(
                                "Eliminar colección",
                                systemImage: "trash"
                            )
                        }
                    }
                }
            }
            .padding(.bottom, 24)
        }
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
    
    
    // MARK: - Delete Collection

    private func deleteCollection() {

        guard let collectionToDelete else {
            return
        }

        if !collections.deleteCollection(
            collectionId: collectionToDelete.id
        ) {

            deletionError = collections.errorMessage
                ?? "No se pudo eliminar la colección."
        }

        self.collectionToDelete = nil
    }

}

// MARK: - Preview

#Preview("Library") {

    NavigationStack {

        LibraryView()
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(FavoritesViewModel())
    .environmentObject(
        CollectionsViewModel(
            collectionsRepository:
                LocalCollectionsRepository(
                    storage:
                        UserDefaultsCollectionsStorage(
                            userDefaults: UserDefaults(
                                suiteName: "SoundSpace.Preview.Collections"
                            )!
                        )
                )
        )
    )
}
