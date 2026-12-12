

import SwiftUI

struct SearchBarView: View {

    // MARK: - Properties

    @Binding var text: String

    var placeholder: String = "Buscar..."

    // MARK: - Body

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundStyle(AppColors.mutedForeground)
                .accessibilityHidden(true)

            TextField(
                placeholder,
                text: $text,
                prompt: Text(placeholder)
                    .foregroundColor(AppColors.mutedForeground)
            )
            .font(AppTypography.body)
            .foregroundStyle(AppColors.foreground)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled(true)
            .submitLabel(.search)

            if !text.isEmpty {

                Button {

                    text = ""

                } label: {

                    Image(systemName: "xmark")
                        .font(.system(size: 14))
                        .foregroundStyle(AppColors.mutedForeground)
                        .frame(width: 28, height: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Limpiar búsqueda")
            }
        }
        .padding(.horizontal, 12)
        .frame(height: 44)
        .frame(maxWidth: .infinity)
        .background(AppColors.input)
        .clipShape(
            RoundedRectangle(cornerRadius: 5)
        )
        .overlay {

            RoundedRectangle(cornerRadius: 5)
                .stroke(AppColors.border, lineWidth: 1)
        }
    }
}

// MARK: - Preview

private struct SearchBarPreview: View {

    @State private var emptySearch = ""
    @State private var albumSearch = "Pink Floyd"
    @State private var collectionSearch = ""

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            Text("Buscador vacío")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SearchBarView(
                text: $emptySearch,
                placeholder: "Buscar álbumes..."
            )

            Text("Buscador con contenido")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SearchBarView(
                text: $albumSearch,
                placeholder: "Buscar álbumes..."
            )

            Text("Buscador de colecciones")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            SearchBarView(
                text: $collectionSearch,
                placeholder: "Buscar colecciones..."
            )
        }
        .padding(20)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .background(AppColors.background)
    }
}

#Preview("Search Bar Variants") {
    SearchBarPreview()
}
