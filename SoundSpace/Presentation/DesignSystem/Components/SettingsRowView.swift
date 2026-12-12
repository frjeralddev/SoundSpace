//
//  SettingsRowView.swift
//  SoundSpace
//
//  Created by Alumno on 28/11/26.
//


import SwiftUI

struct SettingsRowView: View {

    let icon: String
    let title: String

    var value: String? = nil
    var isDestructive: Bool = false
    var hideChevron: Bool = false

    var body: some View {

        VStack(spacing: 0) {

            HStack(spacing: 12) {

                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(
                        isDestructive
                        ? AppColors.danger
                        : AppColors.mutedForeground
                    )
                    .frame(width: 24)

                Text(title)
                    .font(AppTypography.body)
                    .foregroundStyle(
                        isDestructive
                        ? AppColors.danger
                        : AppColors.foreground
                    )

                Spacer()

                if let value {
                    Text(value)
                        .font(AppTypography.body)
                        .foregroundStyle(
                            AppColors.mutedForeground
                        )
                }

                if !hideChevron && !isDestructive {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14))
                        .foregroundStyle(
                            AppColors.mutedForeground
                        )
                }
            }
            .padding(.vertical, 14)

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)
        }
        .contentShape(Rectangle())
    }
}

#Preview {

    VStack(spacing: 0) {

        SettingsRowView(
            icon: "plus.circle",
            title: "Agregar álbum"
        )

        SettingsRowView(
            icon: "pencil",
            title: "Gestionar álbumes"
        )

        SettingsRowView(
            icon: "moon",
            title: "Apariencia",
            value: "Oscuro"
        )

        SettingsRowView(
            icon: "person",
            title: "Cuenta"
        )

        SettingsRowView(
            icon: "info.circle",
            title: "Acerca de SoundSpace"
        )

        SettingsRowView(
            icon: "doc.text",
            title: "Versión",
            value: "1.0.0",
            hideChevron: true
        )

        SettingsRowView(
            icon: "rectangle.portrait.and.arrow.right",
            title: "Cerrar sesión",
            isDestructive: true
        )
        .padding(.top, 16)
    }
    .padding(20)
    .frame(maxHeight: .infinity, alignment: .top)
    .background(AppColors.background)
}
