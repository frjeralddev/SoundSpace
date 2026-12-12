//
//  SkeletonAlbumCardView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


import SwiftUI

struct SkeletonAlbumCardView: View {

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 6) {

            // Album Cover

            Color.clear
                .aspectRatio(1, contentMode: .fit)
                .overlay {

                    GeometryReader { geometry in

                        SkeletonView(
                            width: geometry.size.width,
                            height: geometry.size.height,
                            cornerRadius: 5
                        )
                    }
                }

            // Album Title

            SkeletonView(
                height: 16,
                cornerRadius: 3
            )
            .frame(maxWidth: .infinity)

            // Artist Name

            SkeletonView(
                height: 12,
                cornerRadius: 3
            )
            .frame(maxWidth: 100)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityHidden(true)
    }
}

// MARK: - Preview

#Preview("Skeleton Album Cards") {

    ScrollView(showsIndicators: false) {

        VStack(alignment: .leading, spacing: 24) {

            Text("Tarjetas reales")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            LazyVGrid(
                columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ],
                spacing: 20
            ) {

                AlbumCardView(
                    cover: "Album1",
                    title: "Random Access Memories",
                    artist: "Daft Punk",
                    action: {}
                )

                AlbumCardView(
                    cover: "Album5",
                    title: "Flower Boy",
                    artist: "Tyler, The Creator",
                    action: {}
                )
            }

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            Text("Skeletons")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            LazyVGrid(
                columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ],
                spacing: 20
            ) {

                ForEach(0..<4, id: \.self) { _ in

                    SkeletonAlbumCardView()
                }
            }
        }
        .padding()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColors.background)
}

