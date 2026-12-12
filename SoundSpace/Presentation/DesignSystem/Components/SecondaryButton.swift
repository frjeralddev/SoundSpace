//
//  SecondaryButton.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//


import SwiftUI

struct SecondaryButton: View {

    let title: String
    let action: () -> Void
    let icon: String?
    let expands: Bool

    init(
        title: String,
        action: @escaping () -> Void,
        icon: String? = nil,
        expands: Bool = true
    ) {
        self.title = title
        self.action = action
        self.icon = icon
        self.expands = expands
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {

                if let icon = icon {
                    Image(systemName: icon)
                }

                Text(title)
                    .font(AppTypography.button)
            }
            .padding(.horizontal, 16)
            .frame(height: 44)
            .frame(maxWidth: expands ? .infinity : nil)
            .background(AppColors.secondary)
            .foregroundStyle(AppColors.foreground)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(AppColors.border, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 16) {

        SecondaryButton(
            title: "Cancelar",
            action: {}
        )

        SecondaryButton(
            title: "Agregar álbum",
            action: {},
            icon: "plus",
            expands: false
        )
    }
    .padding()
    .background(AppColors.background)
}
