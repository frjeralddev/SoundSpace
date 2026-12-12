
//
//  EditAlbumListView.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//

import SwiftUI

struct EditAlbumListView: View {

    // MARK: - Properties

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel

    @Environment(\.dismiss) private var dismiss

    @State private var searchText = ""
    
//    @State private var simulateLoading = true

    // MARK: - Filtered Albums

    private var filteredAlbums: [Album] {

        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if query.isEmpty {
            return albumCatalog.albums
        }

        return albumCatalog.albums.filter { album in

            album.title.localizedCaseInsensitiveContains(query) ||
            album.artist.name.localizedCaseInsensitiveContains(query)
        }
    }

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 0) {

            searchSection

            contentSection
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
        }
        .padding(.horizontal, 12)
        .background(AppColors.background)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar(.visible, for: .navigationBar)
        .toolbarBackground(AppColors.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {

            ToolbarItem(placement: .topBarLeading) {

                Button {
                    dismiss()
                } label: {

                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(AppColors.foreground)
                }
                .accessibilityLabel("Volver a Ajustes")
            }

            ToolbarItem(placement: .principal) {

                Text("Gestionar álbumes")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)
            }
        }
        .onAppear {

            if albumCatalog.albums.isEmpty &&
                !albumCatalog.isLoading {

                albumCatalog.loadAlbums()
            }
        }
//        .task {
//
//            // TEMPORAL: Prueba de Skeletons
//            simulateLoading = true
//
//            try? await Task.sleep(for: .seconds(5))
//
//            simulateLoading = false
//        }
    }

    // MARK: - Search Section

    private var searchSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Selecciona un álbum para editarlo o eliminarlo.")
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)

            SearchBarView(
                text: $searchText,
                placeholder: "Buscar álbumes..."
            )

            if !albumCatalog.isLoading &&
                albumCatalog.errorMessage == nil {

                Text(
                    "\(filteredAlbums.count) " +
                    (filteredAlbums.count == 1 ? "álbum" : "álbumes")
                )
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
            }
        }
        .padding(.vertical, 16)
    }

    // MARK: - Content Section

    @ViewBuilder
    private var contentSection: some View {

//        if simulateLoading ||
//            (albumCatalog.isLoading && albumCatalog.albums.isEmpty) {
//
//            loadingSection
        
        if albumCatalog.isLoading &&
            albumCatalog.albums.isEmpty {

            loadingSection

        } else if let error = albumCatalog.errorMessage {

            errorSection(message: error)

        } else if albumCatalog.albums.isEmpty {

            EmptyStateView(
                icon: "books.vertical",
                title: "Catálogo vacío",
                message: "Todavía no hay álbumes disponibles."
            )

        } else if filteredAlbums.isEmpty {

            EmptyStateView(
                icon: "magnifyingglass",
                title: "Sin resultados",
                message: "Prueba con otro título o artista."
            )

        } else {

            albumListSection
        }
    }

    // MARK: - Loading Section

    private var loadingSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVStack(spacing: 0) {

                ForEach(0..<6, id: \.self) { _ in

                    SkeletonAlbumRowView(
                        showChevron: true
                    )

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)
                }
            }
            .padding(.bottom, 24)
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cargando álbumes")
    }
    
    // MARK: - Album List Section

    private var albumListSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVStack(spacing: 0) {

                ForEach(filteredAlbums) { album in

                    NavigationLink {

                        EditAlbumView(album: album)

                    } label: {

                        AlbumListRowView(
                            coverURL: album.coverURL,
                            title: album.title,
                            artistName: album.artist.name,
                            showChevron: true
                        )
                    }
                    .buttonStyle(.plain)

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)
                }
            }
            .padding(.bottom, 24)
        }
        .scrollDismissesKeyboard(.interactively)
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
            .frame(maxWidth: 220)
        }
        .padding(.horizontal, 24)
    }
}

// MARK: - Preview

#Preview("Gestionar álbumes") {

    NavigationStack {

        EditAlbumListView()
    }
    .environmentObject(AlbumCatalogViewModel())
}
#Preview("Estado de carga") {

    ScrollView(showsIndicators: false) {

        LazyVStack(spacing: 0) {

            ForEach(0..<6, id: \.self) { _ in

                SkeletonAlbumRowView()

                Rectangle()
                    .fill(AppColors.border)
                    .frame(height: 1)
            }
        }
        .padding(.horizontal, 12)
    }
    .background(AppColors.background)
}
