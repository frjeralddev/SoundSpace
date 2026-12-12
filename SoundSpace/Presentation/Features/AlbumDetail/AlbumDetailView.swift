
//
//  AlbumDetailView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct AlbumDetailView: View {

    // MARK: - Properties

    let album: Album

    @Environment(\.dismiss) private var dismiss

    @EnvironmentObject private var favorites: FavoritesViewModel
    @EnvironmentObject private var collections: CollectionsViewModel

    @State private var showAddToCollection = false

    // MARK: - Computed Properties

    private var isFavorite: Bool {

        favorites.isFavorite(albumId: album.id)
    }

    private var isInCollection: Bool {

        collections.collections.contains {

            $0.albumIds.contains(album.id)
        }
    }

    // MARK: - Body

    var body: some View {

        ScrollView(showsIndicators: false) {

            VStack(spacing: 0) {

                coverSection

                VStack(spacing: 24) {

                    informationSection

                    actionsSection

                    descriptionSection

                    tracksSection
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .background(AppColors.background)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .sheet(
            isPresented: $showAddToCollection
        ) {

            AddToCollectionSheet(album: album)
        }
    }

    // MARK: - Cover Section

    private var coverSection: some View {

        ZStack(alignment: .top) {

            // Album Cover

            Image(album.coverURL)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .clipped()

            // Gradient

            LinearGradient(
                stops: [
                    .init(
                        color: .clear,
                        location: 0
                    ),
                    .init(
                        color: .clear,
                        location: 0.35
                    ),
                    .init(
                        color: AppColors.background.opacity(0.5),
                        location: 0.65
                    ),
                    .init(
                        color: AppColors.background,
                        location: 1
                    )
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .allowsHitTesting(false)

            // Floating Buttons

            HStack {

                IconButton(
                    icon: "chevron.left",
                    action: {

                        dismiss()
                    },
                    iconColor: AppColors.foreground,
                    backgroundColor: AppColors.background.opacity(0.8),
                    size: 36
                )
                .accessibilityLabel("Volver")

                Spacer()

                IconButton(
                    icon: isFavorite
                        ? "heart.fill"
                        : "heart",
                    action: {

                        favorites.toggleFavorite(
                            albumId: album.id
                        )
                    },
                    iconColor: isFavorite
                        ? AppColors.accent
                        : AppColors.foreground,
                    backgroundColor: AppColors.background.opacity(0.8),
                    size: 36
                )
                .accessibilityLabel(
                    isFavorite
                        ? "Quitar de favoritos"
                        : "Agregar a favoritos"
                )
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
        }
    }

    // MARK: - Information Section

    private var informationSection: some View {

        VStack(spacing: 10) {

            Text(
                "\(album.releaseDate.formatted(.dateTime.year())) · \(album.genre)"
            )
            .font(AppTypography.secondary)
            .foregroundStyle(AppColors.accent)

            Text(album.title)
                .font(AppTypography.largeTitle)
                .foregroundStyle(AppColors.foreground)
                .multilineTextAlignment(.center)

            Text(album.artist.name)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.mutedForeground)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Actions Section

    private var actionsSection: some View {

        HStack(spacing: 12) {

            PrimaryButton(
                title: "Favorito",
                action: {

                    favorites.toggleFavorite(
                        albumId: album.id
                    )
                },
                icon: isFavorite
                    ? "heart.fill"
                    : "heart"
            )
            .frame(maxWidth: .infinity)
            .accessibilityLabel(
                isFavorite
                    ? "Quitar de favoritos"
                    : "Agregar a favoritos"
            )

            SecondaryButton(
                title: "Colección",
                action: {

                    showAddToCollection = true
                },
                icon: isInCollection
                    ? "checkmark"
                    : "plus"
            )
            .frame(maxWidth: .infinity)
            .accessibilityLabel(
                "Administrar colecciones del álbum"
            )
        }
    }

    // MARK: - Description Section

    private var descriptionSection: some View {

        Text(album.description)
            .font(AppTypography.body)
            .foregroundStyle(AppColors.mutedForeground)
            .multilineTextAlignment(.center)
            .lineSpacing(5)
            .frame(maxWidth: .infinity)
    }

    // MARK: - Tracks Section

    private var tracksSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Canciones")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.foreground)

            if album.tracks.isEmpty {

                Text("No hay canciones disponibles.")
                    .font(AppTypography.secondary)
                    .foregroundStyle(AppColors.mutedForeground)
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )

            } else {

                VStack(spacing: 0) {

                    let tracks = album.tracks.sorted {

                        $0.trackNumber < $1.trackNumber
                    }

                    ForEach(tracks, id: \.id) { track in

                        TrackRowView(
                            trackNumber: track.trackNumber,
                            title: track.title,
                            duration: track.duration
                        )

                        if track.id != tracks.last?.id {

                            Rectangle()
                                .fill(AppColors.border)
                                .frame(height: 1)
                        }
                    }
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
    }
}

// MARK: - Preview

#Preview("Album Detail") {

    NavigationStack {

        AlbumDetailView(
            album: Album(
                id: "preview-album",
                title: "Barrio Estación",
                artist: Artist(name: "Los Bunkers"),
                coverURL: "Album4",
                releaseDate: Date(),
                genre: "Rock",
                description: "Un álbum que combina diferentes sonidos y emociones a través de sus canciones.",
                tracks: [
                    Track(
                        id: "1",
                        title: "Primera canción",
                        trackNumber: 1,
                        duration: 252
                    ),
                    Track(
                        id: "2",
                        title: "Segunda canción",
                        trackNumber: 2,
                        duration: 228
                    ),
                    Track(
                        id: "3",
                        title: "Tercera canción",
                        trackNumber: 3,
                        duration: 301
                    ),
                    Track(
                        id: "4",
                        title: "Cuarta canción",
                        trackNumber: 4,
                        duration: 273
                    ),
                    Track(
                        id: "5",
                        title: "Quinta canción",
                        trackNumber: 5,
                        duration: 237
                    )
                ]
            )
        )
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(
        FavoritesViewModel(
            favoritesRepository: LocalFavoritesRepository(
                storage: UserDefaultsFavoritesStorage(
                    userDefaults: UserDefaults(
                        suiteName: "SoundSpace.Preview.Favorites"
                    )!
                )
            )
        )
    )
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
