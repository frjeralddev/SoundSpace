//
//  FavoritesView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct FavoritesView: View {

    // MARK: - Properties

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel
    @EnvironmentObject private var favorites: FavoritesViewModel

    @State private var selectedAlbum: Album?
    @State private var showRemoveAllConfirmation = false

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    // MARK: - Computed Properties

    private var favoriteAlbums: [Album] {

        albumCatalog.albums.filter { album in

            favorites.isFavorite(albumId: album.id)
        }
    }

    private var isInitialLoading: Bool {

        !favorites.favoriteAlbumIds.isEmpty &&
        albumCatalog.isLoading &&
        albumCatalog.albums.isEmpty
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
        .navigationDestination(
            isPresented: isAlbumDetailPresented
        ) {

            if let selectedAlbum {

                AlbumDetailView(album: selectedAlbum)
            }
        }
        .alert(
            "¿Quitar todos los favoritos?",
            isPresented: $showRemoveAllConfirmation
        ) {

            Button("Cancelar", role: .cancel) {}

            Button("Quitar todos", role: .destructive) {

                favorites.removeAllFavorites()
            }

        } message: {

            Text(
                "Se quitarán todos tus favoritos. Los álbumes no se eliminarán del catálogo ni de tus colecciones."
            )
        }
        .onAppear {

            if !favorites.favoriteAlbumIds.isEmpty &&
                albumCatalog.albums.isEmpty &&
                !albumCatalog.isLoading {

                albumCatalog.loadAlbums()
            }
        }
    }

    // MARK: - Header Section

    private var headerSection: some View {

        HStack(alignment: .bottom) {

            VStack(alignment: .leading, spacing: 6) {

                Text("Favoritos")
                    .font(AppTypography.largeTitle)
                    .foregroundStyle(AppColors.foreground)

                if isInitialLoading {

                    SkeletonView(
                        width: 130,
                        height: 16,
                        cornerRadius: 3
                    )

                } else {

                    Text(
                        "\(favorites.favoriteAlbumIds.count) \(favorites.favoriteAlbumIds.count == 1 ? "álbum guardado" : "álbumes guardados")"
                    )
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.mutedForeground)
                }
            }

            Spacer()

            Button {

                showRemoveAllConfirmation = true

            } label: {

                Image(systemName: "heart")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(AppColors.accent)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .disabled(
                favorites.favoriteAlbumIds.isEmpty
            )
            .opacity(
                favorites.favoriteAlbumIds.isEmpty
                ? 0.5 : 1
            )
            .accessibilityLabel(
                "Quitar todos los favoritos"
            )
        }
    }

    // MARK: - Content Section

    @ViewBuilder
    private var contentSection: some View {

        if favorites.favoriteAlbumIds.isEmpty {

            EmptyStateView(
                icon: "heart",
                title: "Aún no hay favoritos",
                message: "Guarda los álbumes que te gusten y aparecerán aquí."
            )

        } else if isInitialLoading {

            loadingSection

        } else if let errorMessage = albumCatalog.errorMessage,
                  albumCatalog.albums.isEmpty {

            errorSection(message: errorMessage)

        } else if favoriteAlbums.isEmpty {

            EmptyStateView(
                icon: "opticaldisc",
                title: "Álbumes no disponibles",
                message: "Tus álbumes favoritos no se encuentran en el catálogo actual."
            )

        } else {

            albumsSection
        }
    }

    // MARK: - Albums Section

    private var albumsSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVGrid(columns: columns, spacing: 24) {

                ForEach(favoriteAlbums) { album in

                    AlbumCardView(
                        cover: album.coverURL,
                        title: album.title,
                        artist: album.artist.name,
                        action: {

                            selectedAlbum = album
                        },
                        overlay: {

                            IconButton(
                                icon: "heart.fill",
                                action: {

                                    favorites.removeFavorite(
                                        albumId: album.id
                                    )
                                },
                                iconColor: AppColors.accent,
                                backgroundColor: AppColors.background,
                                size: 28
                            )
                            .accessibilityLabel(
                                "Quitar \(album.title) de favoritos"
                            )
                        }
                    )
                }
            }
            .padding(.bottom, 24)
        }
    }

    // MARK: - Loading Section

    private var loadingSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVGrid(columns: columns, spacing: 24) {

                ForEach(0..<4, id: \.self) { _ in

                    SkeletonAlbumCardView()
                }
            }
            .padding(.bottom, 24)
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cargando favoritos")
    }

    // MARK: - Error Section

    private func errorSection(message: String) -> some View {

        VStack(spacing: 16) {

            ErrorMessageView(message: message)

            PrimaryButton(
                title: "Intentar nuevamente",
                action: {

                    albumCatalog.loadAlbums()
                }
            )
        }
        .padding(.vertical, 24)
    }
}

// MARK: - Preview

#Preview("Favorites") {

    NavigationStack {

        FavoritesView()
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(
        FavoritesViewModel(
            favoritesRepository: LocalFavoritesRepository(
                storage: UserDefaultsFavoritesStorage(
                    userDefaults: UserDefaults(
                        suiteName: "SoundSpace.Preview.Favorites"
                    ) ?? .standard
                )
            )
        )
    )
}
