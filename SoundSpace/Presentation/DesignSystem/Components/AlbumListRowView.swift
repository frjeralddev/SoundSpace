//
//  AlbumListRowView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct AlbumListRowView: View {
    let coverURL: String
    let title: String
    let artistName: String
    
    var showChevron: Bool = true
    
    var body: some View {

            HStack(spacing: 12) {

                AlbumCoverView(
                    coverURL: coverURL,
                    size: 56,
                    cornerRadius: 5
                )

                VStack(alignment: .leading, spacing: 4) {

                    Text(title)
                        .font(AppTypography.body)
                        .fontWeight(.medium)
                        .foregroundStyle(AppColors.foreground)
                        .lineLimit(1)

                    Text(artistName)
                        .font(AppTypography.secondary)
                        .foregroundStyle(AppColors.mutedForeground)
                        .lineLimit(1)
                }

                Spacer(minLength: 8)

                if showChevron {

                    Image(systemName: "chevron.right")
                        .font(.system(size: 14))
                        .foregroundStyle(AppColors.mutedForeground)
                }
            }
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .accessibilityElement(children: .combine)
        }
    }

    // MARK: - Preview

    #Preview("Album List Row Variants") {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                Text("Con navegación")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                AlbumListRowView(
                    coverURL: "Album8",
                    title: "The Dark Side of the Moon",
                    artistName: "Pink Floyd"
                )

                Divider()
                    .overlay(AppColors.border)

                Text("Sin navegación")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                AlbumListRowView(
                    coverURL: "Album8",
                    title: "This Old Dog",
                    artistName: "Mac DeMarco",
                    showChevron: false
                )

                Divider()
                    .overlay(AppColors.border)

                Text("Sin portada")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                AlbumListRowView(
                    coverURL: "",
                    title: "Álbum de prueba",
                    artistName: "Artista de prueba"
                )

                Divider()
                    .overlay(AppColors.border)

                Text("Título extenso")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                AlbumListRowView(
                    coverURL: "Album8",
                    title: "An Extremely Long Album Title for Testing",
                    artistName: "Artista de prueba"
                )
            }
            .padding(20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
    }
