//
//  ErrorMessageView.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import SwiftUI

struct ErrorMessageView: View {

    let message: String
    
    var body: some View {
        HStack(spacing: 8) {

            Image(systemName: "exclamationmark.circle")
                .font(.system(size: 14))
                .foregroundStyle(AppColors.danger)

            Text(message)
                .font(AppTypography.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
        .foregroundStyle(AppColors.foreground)
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 5))
        .overlay {
            RoundedRectangle(cornerRadius: 5)
                .stroke(AppColors.danger, lineWidth: 1)
        }
    }
}

#Preview {
    VStack(spacing: 12) {

        ErrorMessageView(
            message: "Correo o contraseña incorrectos"
        )

        ErrorMessageView(
            message: "No se pudo conectar con el servidor"
        )

        ErrorMessageView(
            message: "Ocurrió un error al iniciar sesión"
        )
    }
    .padding()
    .background(AppColors.background)
}
