//
//  CollectionDetailView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct CollectionDetailView: View {

    // MARK: - Properties

    let collectionId: String
    let onExplore: () -> Void

    @Environment(\.dismiss) private var dismiss

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel
    @EnvironmentObject private var collections: CollectionsViewModel

    @State private var isEditing = false
    @State private var collectionName = ""
    @State private var selectedAlbum: Album?

    @State private var showClearConfirmation = false
    @State private var operationError: String?

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    // MARK: - Computed Properties

    private var currentCollection: Collection? {

        collections.collection(
            collectionId: collectionId
        )
    }

    private var collectionAlbums: [Album] {

        guard let currentCollection else {
            return []
        }

        return currentCollection.albumIds.compactMap { albumId in

            albumCatalog.albums.first {
                $0.id == albumId
            }
        }
    }

    private var isInitialLoading: Bool {

        !(currentCollection?.albumIds.isEmpty ?? true) &&
        albumCatalog.isLoading &&
        albumCatalog.albums.isEmpty
    }

    private var isValidName: Bool {

        !collectionName.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty
    }

    private var isAlbumDetailPresented: Binding<Bool> {

        Binding(
            get: {
                selectedAlbum != nil
            },
            set: { isPresented in

                if !isPresented {
                    selectedAlbum = nil
                }
            }
        )
    }

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            backSection

            if let currentCollection {

                ScrollView(showsIndicators: false) {

                    VStack(alignment: .leading, spacing: 20) {

                        informationSection(
                            collection: currentCollection
                        )

                        actionsSection

                        contentSection(
                            collection: currentCollection
                        )

                        if isEditing &&
                            !currentCollection.albumIds.isEmpty {

                            destructiveSection
                        }
                    }
                    .padding(.bottom, 24)
                }
                .scrollDismissesKeyboard(.interactively)

            } else {

                EmptyStateView(
                    icon: "books.vertical",
                    title: "Colección no disponible",
                    message: "No se encontró la colección seleccionada."
                )
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .background(AppColors.background)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .navigationDestination(
            isPresented: isAlbumDetailPresented
        ) {

            if let selectedAlbum {

                AlbumDetailView(album: selectedAlbum)
            }
        }
        .confirmationDialog(
            "¿Vaciar colección?",
            isPresented: $showClearConfirmation,
            titleVisibility: .visible
        ) {

            Button("Vaciar", role: .destructive) {

                clearCollection()
            }

            Button("Cancelar", role: .cancel) {}

        } message: {

            Text(
                "Los álbumes se quitarán de esta colección, pero permanecerán en el catálogo."
            )
        }
        .alert(
            "Error",
            isPresented: Binding(
                get: {
                    operationError != nil
                },
                set: { isPresented in

                    if !isPresented {
                        operationError = nil
                    }
                }
            )
        ) {

            Button("Aceptar", role: .cancel) {}

        } message: {

            Text(operationError ?? "")
        }
        .onAppear {

            if !(currentCollection?.albumIds.isEmpty ?? true) &&
                albumCatalog.albums.isEmpty &&
                !albumCatalog.isLoading {

                albumCatalog.loadAlbums()
            }
        }
    }

    // MARK: - Back Section

    private var backSection: some View {

        IconButton(
            icon: "chevron.left",
            action: {
                dismiss()
            },
            iconColor: AppColors.foreground,
            backgroundColor: AppColors.surface,
            size: 36
        )
        .accessibilityLabel("Regresar")
    }

    // MARK: - Information Section

    private func informationSection(
        collection: Collection
    ) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            if isEditing {

                TextField(
                    "Nombre de la colección",
                    text: $collectionName
                )
                .font(AppTypography.largeTitle)
                .foregroundStyle(AppColors.foreground)
                .padding(.vertical, 6)
                .background(AppColors.surface)
                .overlay(alignment: .bottom) {

                    Rectangle()
                        .fill(AppColors.accent)
                        .frame(height: 1)
                }

            } else {

                Text(collection.name)
                    .font(AppTypography.largeTitle)
                    .foregroundStyle(AppColors.foreground)
            }

            Text(collectionSubtitle(collection))
                .font(AppTypography.body)
                .foregroundStyle(AppColors.mutedForeground)
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
    }

    // MARK: - Collection Subtitle

    private func collectionSubtitle(
        _ collection: Collection
    ) -> String {

        let count = collection.albumIds.count

        let albumText =
            "\(count) \(count == 1 ? "álbum" : "álbumes")"

        guard let updatedAt = collection.updatedAt else {

            return albumText
        }

        let calendar = Calendar.current

        if calendar.isDateInToday(updatedAt) {

            return "\(albumText) · Actualizada hoy"

        } else if calendar.isDateInYesterday(updatedAt) {

            return "\(albumText) · Actualizada ayer"

        } else if calendar.isDate(
            updatedAt,
            equalTo: Date(),
            toGranularity: .weekOfYear
        ) {

            return "\(albumText) · Actualizada esta semana"

        } else {

            return "\(albumText) · \(updatedAt.formatted(date: .abbreviated, time: .omitted))"
        }
    }

    // MARK: - Actions Section

    private var actionsSection: some View {

        HStack(spacing: 12) {

            SecondaryButton(
                title: "Agregar",
                action: {
                    onExplore()
                },
                icon: "plus"
            )
            .frame(maxWidth: .infinity)
            .disabled(isEditing)
            .opacity(isEditing ? 0.5 : 1)

            if isEditing {

                PrimaryButton(
                    title: "Listo",
                    action: {
                        finishEditing()
                    },
                    icon: "checkmark"
                )
                .frame(maxWidth: .infinity)
                .disabled(!isValidName)
                .opacity(isValidName ? 1 : 0.5)

            } else {

                SecondaryButton(
                    title: "Editar",
                    action: {

                        collectionName =
                            currentCollection?.name ?? ""

                        isEditing = true
                    },
                    icon: "pencil"
                )
                .frame(maxWidth: .infinity)
            }
        }
    }

    // MARK: - Content Section

    @ViewBuilder
    private func contentSection(
        collection: Collection
    ) -> some View {

        if collection.albumIds.isEmpty {

            EmptyStateView(
                icon: "opticaldisc",
                title: "Colección vacía",
                message: "Explora el catálogo y agrega los álbumes que te gusten."
            )
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)

        } else if isInitialLoading {

            loadingSection

        } else if let errorMessage = albumCatalog.errorMessage,
                  albumCatalog.albums.isEmpty {

            VStack(spacing: 16) {

                ErrorMessageView(message: errorMessage)

                PrimaryButton(
                    title: "Intentar nuevamente",
                    action: {
                        albumCatalog.loadAlbums()
                    }
                )
            }

        } else if collectionAlbums.isEmpty {

            EmptyStateView(
                icon: "opticaldisc",
                title: "Álbumes no disponibles",
                message: "Los álbumes de esta colección no se encuentran en el catálogo actual."
            )

        } else {

            albumsSection
        }
    }

    // MARK: - Albums Section

    private var albumsSection: some View {

        LazyVGrid(columns: columns, spacing: 24) {

            ForEach(collectionAlbums) { album in

                AlbumCardView(
                    cover: album.coverURL,
                    title: album.title,
                    artist: album.artist.name,
                    action: {

                        if !isEditing {

                            selectedAlbum = album
                        }
                    }
                )
                .overlay(alignment: .topLeading) {

                    if isEditing {

                        IconButton(
                            icon: "minus",
                            action: {

                                removeAlbum(
                                    albumId: album.id
                                )
                            },
                            iconColor: AppColors.background,
                            backgroundColor: AppColors.danger,
                            size: 28
                        )
                        .offset(x: -6, y: -6)
                        .accessibilityLabel(
                            "Quitar \(album.title) de la colección"
                        )
                    }
                }
            }
        }
    }

    // MARK: - Loading Section

    private var loadingSection: some View {

        LazyVGrid(columns: columns, spacing: 24) {

            ForEach(0..<4, id: \.self) { _ in

                SkeletonAlbumCardView()
            }
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cargando álbumes")
    }

    // MARK: - Destructive Section

    private var destructiveSection: some View {

        VStack(spacing: 16) {

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            Button {

                showClearConfirmation = true

            } label: {

                HStack(spacing: 8) {

                    Image(systemName: "trash")

                    Text("Vaciar todos los álbumes")
                }
                .font(AppTypography.button)
                .foregroundStyle(AppColors.background)
                .frame(maxWidth: .infinity)
                .frame(height: 46)
                .background(AppColors.danger)
                .clipShape(
                    RoundedRectangle(cornerRadius: 8)
                )
            }
            .buttonStyle(.plain)
        }
        .padding(.top, 8)
    }

    // MARK: - Collection Actions

    private func finishEditing() {

        guard isValidName else {
            return
        }

        let trimmedName = collectionName.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if trimmedName == currentCollection?.name {

            isEditing = false
            return
        }

        if collections.renameCollection(
            collectionId: collectionId,
            name: trimmedName
        ) {

            isEditing = false

        } else {

            showOperationError()
        }
    }

    private func removeAlbum(albumId: String) {

        if !collections.removeAlbum(
            albumId: albumId,
            collectionId: collectionId
        ) {

            showOperationError()
        }
    }

    private func clearCollection() {

        if !collections.clearCollection(
            collectionId: collectionId
        ) {

            showOperationError()
        }
    }

    private func showOperationError() {

        operationError = collections.errorMessage
            ?? "No se pudo completar la operación."
    }
}

// MARK: - Preview

#Preview("Collection Detail") {

    NavigationStack {

        CollectionDetailView(
            collectionId: "preview-collection",
            onExplore: {}
        )
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(FavoritesViewModel())
    .environmentObject(
        CollectionsViewModel(
            collectionsRepository: LocalCollectionsRepository(
                storage: UserDefaultsCollectionsStorage(
                    userDefaults: UserDefaults(
                        suiteName: "SoundSpace.Preview.CollectionDetail"
                    )!
                )
            )
        )
    )
}
