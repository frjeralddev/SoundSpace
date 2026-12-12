//
//  CustomTextField.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import SwiftUI

struct CustomTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let isSecure: Bool
    
    @State private var isPasswordVisible = false

    init(
        title: String,
        placeholder: String,
        text: Binding<String>,
        isSecure: Bool = false
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.isSecure = isSecure
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)

            HStack(spacing: 8) {

                if isSecure && !isPasswordVisible {
                    SecureField(
                        placeholder,
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(AppColors.mutedForeground)
                    )
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.foreground)

                } else {
                    TextField(
                        placeholder,
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(AppColors.mutedForeground)
                    )
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.foreground)
                }

                if isSecure {
                    IconButton(
                        icon: isPasswordVisible ? "eye.slash" : "eye",
                        action: {
                            isPasswordVisible.toggle()
                        },
                        iconColor: AppColors.mutedForeground,
                        size: 32
                    )
                }
            }
            .padding(.horizontal, 12)
            .frame(height: 44)
            .background(AppColors.input)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(AppColors.border, lineWidth: 1)
            }
        }
    }
}

private struct CustomTextFieldPreview: View {

    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {

            CustomTextField(
                title: "Correo electrónico",
                placeholder: "Ingresa tu correo",
                text: $email
            )

            CustomTextField(
                title: "Contraseña",
                placeholder: "Ingresa tu contraseña",
                text: $password,
                isSecure: true
            )
        }
        .padding()
        .background(AppColors.background)
    }
}

#Preview {
    CustomTextFieldPreview()
}

