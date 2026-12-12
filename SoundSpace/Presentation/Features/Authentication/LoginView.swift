//
//  LoginView.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    var onLoginSuccess: () -> Void = {}

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // Encabezado
            VStack(spacing: 12) {
                IconButton(
                    icon: "waveform",
                    action: {},
                    iconColor: AppColors.secondary,
                    backgroundColor: AppColors.primary,
                    size: 60
                )

                Text("SoundSpace")
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.foreground)

                Text("Tus álbumes, en un solo lugar.")
                    .font(AppTypography.button)
                    .foregroundStyle(AppColors.mutedForeground)
            }

            // Formulario
            VStack(spacing: 20) {
                CustomTextField(
                    title: "Correo electrónico",
                    placeholder: "Ingresa tu correo",
                    text: $viewModel.email
                )

                CustomTextField(
                    title: "Contraseña",
                    placeholder: "Ingresa tu contraseña",
                    text: $viewModel.password,
                    isSecure: true
                )

                Text("¿Olvidaste tu contraseña?")
                    .font(AppTypography.secondary)
                    .foregroundStyle(AppColors.mutedForeground)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }

            // Acción principal
            PrimaryButton(
                title: "Iniciar sesión",
                action: {
                    viewModel.login()
                }
            )

            // Registro
            HStack(spacing: 4) {
                Text("¿Aún no tienes cuenta?")
                    .foregroundStyle(AppColors.mutedForeground)

                Text("Crear cuenta")
                    .foregroundStyle(AppColors.primary)
            }
            .font(AppTypography.button)

            Spacer()

            if let errorMessage = viewModel.errorMessage {
                ErrorMessageView(message: errorMessage)
            }

            // Términos
            HStack(spacing: 4) {
                Text("Al continuar aceptas los")
                Text("términos de uso.")
            }
            .font(AppTypography.secondary)
            .foregroundStyle(AppColors.mutedForeground)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
        .onChange(of: viewModel.isAuthenticated) { _, isAuthenticated in
            if isAuthenticated {
                onLoginSuccess()
            }
        }
    }
}

#Preview {
    LoginView()
}
