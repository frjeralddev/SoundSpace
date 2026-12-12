//
//  ExploreView.swift
//  SoundSpace
//
//  Created by Alumno on 21/11/26.
//


import SwiftUI

struct ExploreView: View {

    // MARK: - Properties

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel
    @State private var selectedAlbum: Album?

    @State private var searchText = ""
    @State private var selectedCategory = "Todos"
//    // TEMPORAL: Prueba de Skeletons
//    @State private var simulateLoading = true

    
    private var categories: [String] {

        let genres = albumCatalog.albums.map { album in

            album.genre.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
        }

        let validGenres = genres.filter { !$0.isEmpty }

        let uniqueGenres = Set(validGenres)

        return ["Todos"] + uniqueGenres.sorted()
    }


    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    

    // MARK: - Filtered Albums

    private var filteredAlbums: [Album] {

        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        return albumCatalog.albums.filter { album in

            let matchesSearch =
                query.isEmpty ||
                album.title.localizedCaseInsensitiveContains(query) ||
                album.artist.name.localizedCaseInsensitiveContains(query)

            let matchesCategory =
                selectedCategory == "Todos" ||
                album.genre.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ) == selectedCategory

            return matchesSearch && matchesCategory
        }
    }

    private var isInitialLoading: Bool {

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

            searchSection

            if isInitialLoading {

                    categoriesLoadingSection

                } else {

                    categoriesSection
                }

                contentSection
                    .frame(
                        maxWidth: .infinity,
                        maxHeight: .infinity
                    )
            }
        .padding()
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
        .onAppear {

            if albumCatalog.albums.isEmpty && !albumCatalog.isLoading {

                albumCatalog.loadAlbums()

            }
        }
//        .task {
//            
//            // TEMPORAL: Prueba de Skeletons
//
//            simulateLoading = true
//
//            do {
//
//                try await Task.sleep(for: .seconds(5))
//
//                simulateLoading = false
//
//            } catch {
//
//                return
//            }
//        }
    }

    // MARK: - Header Section

    private var headerSection: some View {

        Text("Explorar")
            .font(AppTypography.title)
            .foregroundStyle(AppColors.foreground)
    }

    // MARK: - Search Section

    private var searchSection: some View {

        SearchBarView(
            text: $searchText,
            placeholder: "Buscar álbumes, artistas..."
        )
    }

    // MARK: - Categories Section

    private var categoriesSection: some View {

        ScrollView(.horizontal, showsIndicators: false) {

            HStack(spacing: 12) {

                ForEach(categories, id: \.self) { category in

                    CategoryChip(
                        title: category,
                        isSelected: selectedCategory == category,
                        action: {

                            selectedCategory = category
                        }
                    )
                }
            }
        }
    }

    
    // MARK: - Categories Loading Section

    private var categoriesLoadingSection: some View {

        ScrollView(.horizontal, showsIndicators: false) {

            HStack(spacing: 12) {

                ForEach([70, 65, 95, 80], id: \.self) { width in

                    SkeletonView(
                        width: CGFloat(width),
                        height: 32,
                        cornerRadius: 16
                    )
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
    
    
    // MARK: - Content Section

    @ViewBuilder
    private var contentSection: some View {

        if isInitialLoading {

            albumsLoadingSection

        } else if let errorMessage = albumCatalog.errorMessage {

            VStack(spacing: 16) {

                ErrorMessageView(message: errorMessage)

                PrimaryButton(
                    title: "Intentar nuevamente",
                    action: {
                        albumCatalog.loadAlbums()
                    }
                )
            }
            .padding(.vertical, 24)

        } else if albumCatalog.albums.isEmpty {

            EmptyStateView(
                icon: "opticaldisc",
                title: "Catálogo vacío",
                message: "Todavía no hay álbumes disponibles."
            )

        } else if filteredAlbums.isEmpty {

            EmptyStateView(
                icon: "magnifyingglass",
                title: "Sin resultados",
                message: "Prueba con otro título, artista o género."
            )

        } else {

            albumsSection
        }
    }


    // MARK: - Albums Section
    private var albumsSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVGrid(columns: columns, spacing: 20) {

                ForEach(filteredAlbums) { album in

                    AlbumCardView(
                        cover: album.coverURL,
                        title: album.title,
                        artist: album.artist.name,
                        action: {
                            selectedAlbum = album
                        }
                    )
                }
            }
            .padding(.bottom, 24)
        }
        .scrollDismissesKeyboard(.interactively)
    }
    
    // MARK: - Albums Loading Section

    private var albumsLoadingSection: some View {

        ScrollView(showsIndicators: false) {

            LazyVGrid(columns: columns, spacing: 20) {

                ForEach(0..<6, id: \.self) { _ in

                    SkeletonAlbumCardView()
                }
            }
            .padding(.bottom, 24)
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cargando álbumes")
    }


}

// MARK: - Preview

#Preview {

    NavigationStack {

        ExploreView()
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(FavoritesViewModel())
    .environmentObject(CollectionsViewModel())
}
