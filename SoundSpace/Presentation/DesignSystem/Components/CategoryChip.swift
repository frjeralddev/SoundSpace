//
//  CategoryChip.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import SwiftUI

struct CategoryChip: View {

    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTypography.secondary)
                .foregroundStyle(
                    isSelected
                    ? AppColors.primaryForeground
                    : AppColors.mutedForeground
                )
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    isSelected
                    ? AppColors.primary
                    : AppColors.surface
                )
                .clipShape(Capsule())
                .overlay {
                    Capsule()
                        .stroke(
                            isSelected
                            ? Color.clear
                            : AppColors.border,
                            lineWidth: 1
                        )
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack(spacing: 12) {

        CategoryChip(
            title: "Rock",
            isSelected: true,
            action: {}
        )

        CategoryChip(
            title: "Pop",
            isSelected: false,
            action: {}
        )
    }
    .padding()
    .background(AppColors.background)
}


#Preview("Category Chip Skeletons") {

    VStack(alignment: .leading, spacing: 24) {

        Text("Categorías reales")
            .font(AppTypography.sectionTitle)
            .foregroundStyle(AppColors.foreground)

        HStack(spacing: 12) {

            CategoryChip(
                title: "Todos",
                isSelected: true,
                action: {}
            )

            CategoryChip(
                title: "Rock",
                isSelected: false,
                action: {}
            )

            CategoryChip(
                title: "Indie Rock",
                isSelected: false,
                action: {}
            )
        }

        Rectangle()
            .fill(AppColors.border)
            .frame(height: 1)

        Text("Skeletons de categorías")
            .font(AppTypography.sectionTitle)
            .foregroundStyle(AppColors.foreground)

        HStack(spacing: 12) {

            ForEach([70, 65, 95], id: \.self) { width in

                SkeletonView(
                    width: CGFloat(width),
                    height: 32,
                    cornerRadius: 16
                )
            }
        }
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColors.background)
}
