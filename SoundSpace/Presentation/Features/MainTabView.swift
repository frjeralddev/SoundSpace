
import SwiftUI

struct MainTabView: View {

    @State private var selectedTab = 0
    @StateObject private var albumCatalog = AlbumCatalogViewModel()
    @StateObject private var favorites = FavoritesViewModel()
    @StateObject private var collections = CollectionsViewModel()
    
    var body: some View {

        VStack(spacing: 0) {

            // Contenido de las pestañas
            Group {
                switch selectedTab {
                case 0:
                    NavigationStack {
                        HomeView()
                    }

                case 1:
                    NavigationStack {
                        ExploreView()
                    }

                case 2:
                    NavigationStack {
                        LibraryView(onExplore: {
                            
                            selectedTab = 1
                        })
                    }

                default:
                    NavigationStack {
                        FavoritesView()
                    }
                }
            }

            Spacer(minLength: 0)

            // Barra de navegación personalizada
            HStack(spacing: 0) {

                tabButton(
                    title: "Inicio",
                    icon: "house",
                    index: 0
                )

                tabButton(
                    title: "Explorar",
                    icon: "magnifyingglass",
                    index: 1
                )

                tabButton(
                    title: "Biblioteca",
                    icon: "books.vertical",
                    index: 2
                )

                tabButton(
                    title: "Favoritos",
                    icon: "heart",
                    index: 3
                )
            }
            .padding(.top, 12)
            .padding(.bottom, 8)
            .background(AppColors.background)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(AppColors.border)
                    .frame(height: 1)
            }
        }
        .environmentObject(albumCatalog)
        .environmentObject(favorites)
        .environmentObject(collections)
        .background(AppColors.background)
    }

    // Componente de cada pestaña
    private func tabButton(
        title: String,
        icon: String,
        index: Int
    ) -> some View {

        let isSelected = selectedTab == index

        return Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {

                Image(systemName: icon)
                    .font(.system(size: 24))

                Text(title)
                    .font(AppTypography.button)

                Circle()
                    .fill(
                        isSelected
                        ? AppColors.primary
                        : Color.clear
                    )
                    .frame(width: 4, height: 4)
            }
            .foregroundStyle(
                isSelected
                ? AppColors.foreground
                : AppColors.mutedForeground
            )
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MainTabView()
}
