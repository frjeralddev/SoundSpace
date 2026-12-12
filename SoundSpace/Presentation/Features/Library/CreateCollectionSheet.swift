//
//  CreateCollectionSheet.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//


import SwiftUI

struct CreateCollectionSheet: View {

    // MARK: - Properties

    @Environment(\.dismiss) private var dismiss

    @EnvironmentObject private var collections: CollectionsViewModel

    @State private var collectionName = ""
    @State private var creationError: String?

    private var isValidName: Bool {

        !collectionName.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty
    }

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Nueva colección")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            CustomTextField(
                title: "Nombre",
                placeholder: "Nombre de la colección",
                text: $collectionName
            )

            if let creationError {

                ErrorMessageView(message: creationError)
            }

            HStack(spacing: 12) {

                SecondaryButton(
                    title: "Cancelar",
                    action: {
                        dismiss()
                    }
                )

                PrimaryButton(
                    title: "Crear",
                    action: {
                        createCollection()
                    }
                )
                .disabled(!isValidName)
                .opacity(isValidName ? 1 : 0.5)
            }
        }
        .padding(16)
        .background(AppColors.surface)
        .clipShape(
            RoundedRectangle(cornerRadius: 8)
        )
        .overlay {

            RoundedRectangle(cornerRadius: 8)
                .stroke(AppColors.border, lineWidth: 1)
        }
        .padding(20)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .background(AppColors.background)
        .presentationDetents([.height(280), .medium])
        .presentationDragIndicator(.visible)
    }

    // MARK: - Create Collection

    private func createCollection() {

        guard isValidName else {

            return
        }

        creationError = nil

        if collections.createCollection(
            name: collectionName
        ) {

            dismiss()

        } else {

            creationError = collections.errorMessage
                ?? "No se pudo crear la colección."
        }
    }
}

// MARK: - Preview

#Preview("Create Collection") {

    CreateCollectionSheet()
        .environmentObject(
            CollectionsViewModel(
                collectionsRepository:
                    LocalCollectionsRepository(
                        storage:
                            UserDefaultsCollectionsStorage(
                                userDefaults: UserDefaults(
                                    suiteName: "SoundSpace.Preview.Collections"
                                )!
                            )
                    )
            )
        )
}
