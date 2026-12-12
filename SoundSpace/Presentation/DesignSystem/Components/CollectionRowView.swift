//
//  CollectionRowView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


import SwiftUI

struct CollectionRowView: View {

    // MARK: - Properties

    let title: String
    let albumCount: Int

    var coverURL: String? = nil
    var showChevron: Bool = true

    // MARK: - Body

    var body: some View {

        HStack(spacing: 12) {

            coverSection

            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(AppTypography.body)
                    .fontWeight(.medium)
                    .foregroundStyle(AppColors.foreground)
                    .lineLimit(1)

                Text(
                    "\(albumCount) \(albumCount == 1 ? "álbum" : "álbumes")"
                )
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
            }

            Spacer(minLength: 8)

            if showChevron {

                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundStyle(AppColors.mutedForeground)
            }
        }
        .padding(.vertical, 12)
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .contentShape(Rectangle())
    }

    // MARK: - Cover Section

    @ViewBuilder
    private var coverSection: some View {

        if let coverURL, !coverURL.isEmpty {

            AlbumCoverView(
                coverURL: coverURL,
                size: 64,
                cornerRadius: 5
            )

        } else {

            RoundedRectangle(cornerRadius: 5)
                .fill(AppColors.surface)
                .frame(width: 64, height: 64)
                .overlay {

                    Image(systemName: "opticaldisc")
                        .font(.system(size: 24))
                        .foregroundStyle(
                            AppColors.mutedForeground
                        )
                }
        }
    }
}

// MARK: - Preview

#Preview("Collection Row Variants") {

    VStack(alignment: .leading, spacing: 24) {

        Text("Mis colecciones")
            .font(AppTypography.title)
            .foregroundStyle(AppColors.foreground)

        VStack(spacing: 0) {

            CollectionRowView(
                title: "Para la carretera",
                albumCount: 4,
                coverURL: "Album1"
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            CollectionRowView(
                title: "Domingos suaves",
                albumCount: 2,
                coverURL: "Album5"
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            CollectionRowView(
                title: "Rock favorito",
                albumCount: 0
            )
        }

        Text("Sin indicador de navegación")
            .font(AppTypography.title)
            .foregroundStyle(AppColors.foreground)

        CollectionRowView(
            title: "Mi colección",
            albumCount: 1,
            coverURL: "Album1",
            showChevron: false
        )

        Spacer()
    }
    .padding()
    .frame(
        maxWidth: .infinity,
        maxHeight: .infinity
    )
    .background(AppColors.background)
}
