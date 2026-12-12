import SwiftUI

struct HomeView: View {

    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel
    @State private var selectedAlbum: Album?
    // Prueba de Skeletons:
    // @State private var simulateLoading = true

    private let columns = [

        GridItem(.flexible(), spacing: 16),

        GridItem(.flexible(), spacing: 16)

    ]

    private var featuredAlbum: Album? {

        albumCatalog.albums.first {

            $0.title == "Barrio Estación"

        } ?? albumCatalog.albums.first

    }

    private var discoverAlbums: [Album] {

        guard let featuredAlbum else {

            return albumCatalog.albums

        }

        return albumCatalog.albums.filter {

            $0.id != featuredAlbum.id

        }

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

    var body: some View {

        VStack(spacing: 24) {

            // Encabezado

            HStack {

                Text("SoundSpace")
                    .foregroundStyle(AppColors.foreground)
                    .font(AppTypography.title)

                Spacer()

                NavigationLink {

                    SettingsView()

                } label: {

                    Image(systemName: "gearshape")
                        .font(.system(size: 18))
                        .foregroundStyle(AppColors.mutedForeground)
                        .frame(width: 40, height: 40)
                        .background(AppColors.secondary)
                        .clipShape(Circle())

                }
                .buttonStyle(.plain)

            }

            ScrollView(showsIndicators: false) {

                VStack(spacing: 24) {

                    if albumCatalog.isLoading && albumCatalog.albums.isEmpty {

                        loadingSection

//                    if simulateLoading ||
//                        (albumCatalog.isLoading && albumCatalog.albums.isEmpty) {
//
//                        loadingSection
                    } else if let errorMessage = albumCatalog.errorMessage {

                        VStack(spacing: 12) {

                            Text("No pudimos cargar los álbumes")
                                .font(AppTypography.title)
                                .foregroundStyle(AppColors.foreground)

                            Text(errorMessage)
                                .font(AppTypography.secondary)
                                .foregroundStyle(AppColors.mutedForeground)
                                .multilineTextAlignment(.center)

                            Button("Intentar nuevamente") {

                                albumCatalog.loadAlbums()

                            }
                            .foregroundStyle(AppColors.primary)

                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)

                    } else if let featuredAlbum {

                        // Álbum destacado

                        VStack(alignment: .leading, spacing: 10) {

                            Text("Destacado")
                                .font(AppTypography.title)
                                .foregroundStyle(AppColors.foreground)
                            
                            Button {

                                    selectedAlbum = featuredAlbum

                                } label: {

                                    ZStack(alignment: .bottomLeading) {

                                        Image(featuredAlbum.coverURL)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(height: 190)
                                            .frame(maxWidth: .infinity)
                                            .clipped()

                                        LinearGradient(
                                            colors: [
                                                .clear,
                                                .black.opacity(0.8)
                                            ],
                                            startPoint: .center,
                                            endPoint: .bottom
                                        )

                                        VStack(alignment: .leading, spacing: 5) {

                                            Text("ÁLBUM DESTACADO")
                                                .font(AppTypography.secondary)
                                                .foregroundStyle(AppColors.primary)

                                            Text(featuredAlbum.title)
                                                .font(AppTypography.title)
                                                .foregroundStyle(.white)

                                            Text(
                                                "\(featuredAlbum.artist.name) · \(featuredAlbum.releaseDate.formatted(.dateTime.year()))"
                                            )
                                            .font(AppTypography.secondary)
                                            .foregroundStyle(.white.opacity(0.8))
                                        }
                                        .padding(16)
                                    }
                                    .frame(height: 190)
                                    .clipShape(
                                        RoundedRectangle(cornerRadius: 5)
                                    )
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                            }

                        // Encabezado de descubrir

                        HStack {

                            Text("Para descubrir")
                                .foregroundStyle(AppColors.foreground)
                                .font(AppTypography.title)

                            Spacer()

                            Button(action: {}) {

                                Text("Ver todo")
                                    .foregroundStyle(AppColors.mutedForeground)
                                    .font(AppTypography.button)

                            }
                            .buttonStyle(.plain)

                        }

                        // Álbumes obtenidos de la API

                        LazyVGrid(columns: columns, spacing: 20) {

                            ForEach(discoverAlbums) { album in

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

                    } else {

                        Text("Todavía no hay álbumes disponibles.")
                            .foregroundStyle(AppColors.mutedForeground)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)

                    }

                }

            }

        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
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
//            try? await Task.sleep(for: .seconds(5))
//
//            simulateLoading = false
//        }

    }
    
    // MARK: - Loading Section

    private var loadingSection: some View {

        VStack(spacing: 24) {

            // Featured Album Skeleton

            VStack(alignment: .leading, spacing: 10) {

                Text("Destacado")
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.foreground)

                SkeletonView(
                    height: 190,
                    cornerRadius: 5
                )
            }

            // Discover Header

            HStack {

                Text("Para descubrir")
                    .foregroundStyle(AppColors.foreground)
                    .font(AppTypography.title)
                    
                Spacer()

                Text("Ver todo")
                    .foregroundStyle(AppColors.mutedForeground)
                    .font(AppTypography.button)
            }

            // Albums Grid Skeleton

            LazyVGrid(columns: columns, spacing: 20) {

                ForEach(0..<6, id: \.self) { _ in

                    SkeletonAlbumCardView()
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cargando álbumes")
    }


}

#Preview {

    NavigationStack {

        HomeView()
    }
    .environmentObject(AlbumCatalogViewModel())
    .environmentObject(FavoritesViewModel())
    .environmentObject(CollectionsViewModel())
}
