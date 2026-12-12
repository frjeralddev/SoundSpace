//
//  SkeletonView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct SkeletonView: View {

    // MARK: - Properties

    var width: CGFloat? = nil
    var height: CGFloat = 16
    var cornerRadius: CGFloat = 5

    @State private var isAnimating = false

    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    // MARK: - Body

    var body: some View {

        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(AppColors.surface)
            .overlay {

                if !reduceMotion {

                    GeometryReader { geometry in

                        LinearGradient(
                            colors: [
                                Color.clear,
                                AppColors.mutedForeground.opacity(0.18),
                                Color.clear
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(
                            width: geometry.size.width * 0.7
                        )
                        .offset(
                            x: isAnimating
                                ? geometry.size.width
                                : -geometry.size.width
                        )
                    }
                }
            }
            .frame(width: width, height: height)
            .clipShape(
                RoundedRectangle(cornerRadius: cornerRadius)
            )
            .onAppear {

                guard !reduceMotion else {
                    return
                }

                withAnimation(
                    .linear(duration: 1.5)
                    .repeatForever(autoreverses: false)
                ) {
                    isAnimating = true
                }
            }
            .accessibilityHidden(true)
    }
}

// MARK: - Preview

#Preview("Skeleton Variants") {

    ScrollView(showsIndicators: false) {

        VStack(alignment: .leading, spacing: 24) {

            Text("Portadas")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            HStack(alignment: .bottom, spacing: 16) {

                SkeletonView(
                    width: 56,
                    height: 56
                )

                SkeletonView(
                    width: 100,
                    height: 100
                )

                SkeletonView(
                    width: 144,
                    height: 144
                )
            }

            Divider()

            Text("Líneas de texto")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            VStack(alignment: .leading, spacing: 8) {

                SkeletonView(
                    width: 220,
                    height: 18
                )

                SkeletonView(
                    width: 150,
                    height: 14
                )

                SkeletonView(
                    width: 90,
                    height: 12
                )
            }

            Divider()

            Text("Ancho adaptable")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SkeletonView(height: 16)

            Divider()

            Text("Formas personalizadas")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            HStack(spacing: 16) {

                SkeletonView(
                    width: 64,
                    height: 64,
                    cornerRadius: 0
                )

                SkeletonView(
                    width: 64,
                    height: 64,
                    cornerRadius: 5
                )

                SkeletonView(
                    width: 64,
                    height: 64,
                    cornerRadius: 32
                )
            }
        }
        .padding(20)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColors.background)
}
