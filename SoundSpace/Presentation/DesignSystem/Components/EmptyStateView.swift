//
//  EmptyStateView.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI
    struct EmptyStateView: View {
        // MARK: - Properties

            let icon: String
            let title: String
            let message: String

            var actionTitle: String? = nil
            var action: (() -> Void)? = nil

            // MARK: - Body

            var body: some View {

                VStack(spacing: 12) {

                    Image(systemName: icon)
                        .font(.system(size: 40, weight: .light))
                        .foregroundStyle(AppColors.mutedForeground)
                        .accessibilityHidden(true)
                        .padding(.bottom, 4)

                    Text(title)
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.foreground)
                        .multilineTextAlignment(.center)

                    Text(message)
                        .font(AppTypography.secondary)
                        .foregroundStyle(AppColors.mutedForeground)
                        .multilineTextAlignment(.center)

                    if let actionTitle, let action {

                        PrimaryButton(
                            title: actionTitle,
                            action: action
                        )
                        .frame(maxWidth: 220)
                        .padding(.top, 8)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 40)
                .frame(maxWidth: .infinity)
            }
        }

        // MARK: - Preview

        #Preview("Empty State Variants") {

            ScrollView(showsIndicators: false) {

                VStack(spacing: 0) {

                    EmptyStateView(
                        icon: "opticaldisc",
                        title: "No hay álbumes",
                        message: "Todavía no hay álbumes registrados."
                    )

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)

                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "Sin resultados",
                        message: "Intenta buscar otro título o artista."
                    )

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)

                    EmptyStateView(
                        icon: "heart",
                        title: "Sin favoritos",
                        message: "Tus álbumes favoritos aparecerán aquí."
                    )

                    Rectangle()
                        .fill(AppColors.border)
                        .frame(height: 1)

                    EmptyStateView(
                        icon: "books.vertical",
                        title: "Sin colecciones",
                        message: "Organiza tus álbumes en colecciones.",
                        actionTitle: "Crear colección",
                        action: {
                            print("Crear colección")
                        }
                    )
                }
                .padding(20)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColors.background)
        }

