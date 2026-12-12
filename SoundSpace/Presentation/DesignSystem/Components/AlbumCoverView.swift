//
//  AlbumCoverView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct AlbumCoverView: View {
    let coverURL: String

        var size: CGFloat = 56
        var cornerRadius: CGFloat = 5
    
    var body: some View {
        coverContent
                    .frame(width: size, height: size)
                    .background(AppColors.surface)
                    .clipShape(
                        RoundedRectangle(cornerRadius: cornerRadius)
                    )
            }

            // MARK: - Cover Content

            @ViewBuilder
            private var coverContent: some View {

                if let localImage = UIImage(named: coverURL) {

                    Image(uiImage: localImage)
                        .resizable()
                        .scaledToFill()

                } else if let url = URL(string: coverURL),
                          let scheme = url.scheme?.lowercased(),
                          scheme == "https" || scheme == "http" {

                    AsyncImage(url: url) { phase in

                        switch phase {

                        case .empty:

                            ProgressView()
                                .tint(AppColors.mutedForeground)

                        case .success(let image):

                            image
                                .resizable()
                                .scaledToFill()

                        case .failure:

                            placeholder

                        @unknown default:

                            placeholder
                        }
                    }

                } else {

                    placeholder
                }
            }

            // MARK: - Placeholder

            private var placeholder: some View {

                ZStack {

                    AppColors.surface

                    Image(systemName: "opticaldisc")
                        .font(.system(size: size * 0.4))
                        .foregroundStyle(AppColors.mutedForeground)
                }
            }
        }

        // MARK: - Preview

        #Preview("Album Cover Variants") {

            VStack(alignment: .leading, spacing: 24) {

                Text("Tamaños de portada")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                HStack(alignment: .bottom, spacing: 16) {

                    VStack(spacing: 8) {

                        AlbumCoverView(
                            coverURL: "Album8",
                            size: 56
                        )

                        Text("56 × 56")
                    }

                    VStack(spacing: 8) {

                        AlbumCoverView(
                            coverURL: "Album8",
                            size: 100
                        )

                        Text("100 × 100")
                    }

                    VStack(spacing: 8) {

                        AlbumCoverView(
                            coverURL: "Album8",
                            size: 144
                        )

                        Text("144 × 144")
                    }
                }
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)

                Divider()

                Text("Portadas no disponibles")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                HStack(spacing: 16) {

                    AlbumCoverView(
                        coverURL: "",
                        size: 80
                    )

                    AlbumCoverView(
                        coverURL: "ImagenInexistente",
                        size: 80
                    )
                }

                Divider()

                Text("Bordes personalizados")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                HStack(spacing: 16) {

                    AlbumCoverView(
                        coverURL: "Album8",
                        size: 80,
                        cornerRadius: 0
                    )

                    AlbumCoverView(
                        coverURL: "Album8",
                        size: 80,
                        cornerRadius: 5
                    )

                    AlbumCoverView(
                        coverURL: "Album8",
                        size: 80,
                        cornerRadius: 12
                    )
                }
            }
            .padding(20)
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .topLeading
            )
            .background(AppColors.background)
        }
