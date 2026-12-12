//
//  SkeletonAlbumRowView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct SkeletonAlbumRowView: View {

    // MARK: - Properties

    var showChevron: Bool = true

    // MARK: - Body

    var body: some View {

        HStack(spacing: 12) {

            // Album Cover

            SkeletonView(
                width: 56,
                height: 56,
                cornerRadius: 5
            )

            // Album Information

            VStack(alignment: .leading, spacing: 4) {

                SkeletonView(
                    height: 16,
                    cornerRadius: 3
                )
                .frame(maxWidth: 180)

                SkeletonView(
                    height: 12,
                    cornerRadius: 3
                )
                .frame(maxWidth: 110)
            }

            Spacer(minLength: 8)

            // Navigation Indicator

            if showChevron {

                SkeletonView(
                    width: 10,
                    height: 14,
                    cornerRadius: 3
                )
            }
        }
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityHidden(true)
    }
}

// MARK: - Preview

#Preview("Skeleton Album Row Variants") {

    ScrollView(showsIndicators: false) {

        VStack(alignment: .leading, spacing: 16) {

            Text("Con navegación")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SkeletonAlbumRowView()

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            Text("Sin navegación")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SkeletonAlbumRowView(
                showChevron: false
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            Text("Lista durante la carga")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            VStack(spacing: 0) {

                ForEach(0..<6, id: \.self) { _ in

                    SkeletonAlbumRowView()

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)
                }
            }
        }
        .padding(20)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColors.background)
}

