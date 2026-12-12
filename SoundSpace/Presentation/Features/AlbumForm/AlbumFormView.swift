//
//  AlbumFormView.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import SwiftUI

struct AlbumFormView: View {

    @ObservedObject var viewModel: AlbumFormViewModel
    @EnvironmentObject private var albumCatalog: AlbumCatalogViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteConfirmation = false

    var onSaveSuccess: () -> Void = {}
    
    private var isProcessing: Bool {
        viewModel.isSaving || viewModel.isDeleting
    }

    var body: some View {
        
        
        ScrollView(showsIndicators: false) {

            VStack(alignment: .leading, spacing: 24) {

                generalInformationSection

                tracksSection

                messagesSection
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
            .disabled(isProcessing)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) {
            saveButton
        }
        .navigationTitle(
            viewModel.isEditing ? "Editar álbum" : "Nuevo álbum"
        )
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {

            ToolbarItem(placement: .topBarLeading) {

                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(AppColors.foreground)
                }
                .disabled(isProcessing)
                .accessibilityLabel("Volver")
            }

            if viewModel.isEditing {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {
                        showDeleteConfirmation = true
                    } label: {

                        if viewModel.isDeleting {

                            ProgressView()

                        } else {

                            Image(systemName: "trash")
                                .foregroundStyle(AppColors.danger)
                        }
                    }
                    .disabled(isProcessing)
                }
            }
        }
        .alert(
            "¿Eliminar álbum?",
            isPresented: $showDeleteConfirmation
        ) {

            Button("Cancelar", role: .cancel) {}

            Button("Eliminar", role: .destructive) {

                Task {

                    await viewModel.deleteAlbum(using: albumCatalog)

                    if viewModel.isDeleted {
                        onSaveSuccess()
                    }
                }
            }

        } message: {

            Text(
                "Esta acción eliminará el álbum permanentemente y no se puede deshacer."
            )
        }
    }

    // MARK: - General Information

    private var generalInformationSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Información general")
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.foreground)

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            CustomTextField(
                title: "Título",
                placeholder: "Ej. The Dark Side of the Moon",
                text: $viewModel.title
            )

            CustomTextField(
                title: "Artista o Banda",
                placeholder: "Ej. Pink Floyd",
                text: $viewModel.artistName
            )

            HStack(alignment: .top, spacing: 16) {

                CustomDateField(
                    title: "Fecha de salida",
                    date: $viewModel.releaseDate
                )
                .frame(maxWidth: .infinity)

                CustomTextField(
                    title: "Género",
                    placeholder: "Ej. Rock",
                    text: $viewModel.genre
                )
                .frame(maxWidth: .infinity)
            }

            CustomTextField(
                title: "URL de la portada",
                placeholder: "Ej. Album8 o https://...",
                text: $viewModel.coverURL
            )

            descriptionField
        }
    }

    // MARK: - Description Field

    private var descriptionField: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Descripción")
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)

            TextField(
                "Descripción",
                text: $viewModel.albumDescription,
                prompt: Text("Breve reseña del álbum...")
                    .foregroundColor(AppColors.mutedForeground),
                axis: .vertical
            )
            .font(AppTypography.body)
            .foregroundStyle(AppColors.foreground)
            .lineLimit(4...8)
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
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

    // MARK: - Tracks Section

    private var tracksSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {

                Text("Canciones (Tracks)")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.foreground)

                Spacer()

                Button {

                    viewModel.addTrack()

                } label: {

                    HStack(spacing: 4) {

                        Image(systemName: "plus")
                            .font(.system(size: 14))

                        Text("Agregar")
                            .font(AppTypography.body)
                    }
                    .foregroundStyle(AppColors.accent)
                }
                .buttonStyle(.plain)
            }

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            ForEach($viewModel.tracks) { $track in

                let trackNumber = (
                    viewModel.tracks.firstIndex {
                        $0.id == track.id
                    } ?? 0
                ) + 1

                TrackFormRowView(
                    trackNumber: trackNumber,
                    title: $track.title,
                    duration: $track.duration,
                    onRemove: {
                        viewModel.removeTrack(id: track.id)
                    },
                    canRemove: true
                )
            }

            if viewModel.tracks.isEmpty {

                Text("Todavía no hay canciones agregadas.")
                    .font(AppTypography.secondary)
                    .foregroundStyle(AppColors.mutedForeground)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
        }
    }

    // MARK: - Messages Section

    private var messagesSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            if let message = viewModel.validationMessage {

                ErrorMessageView(message: message)
            }

            if let error = viewModel.saveError {

                ErrorMessageView(message: error)
            }

            if let error = viewModel.deleteError {

                ErrorMessageView(message: error)
            }
        }
    }

    // MARK: - Save Button

    private var saveButton: some View {

        VStack(spacing: 0) {

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            VStack {

                if isProcessing {

                    HStack(spacing: 8) {

                        ProgressView()
                            .tint(AppColors.primaryForeground)

                        Text(
                            viewModel.isDeleting
                            ? "Eliminando álbum..."
                            : "Guardando álbum..."
                        )
                        .font(AppTypography.button)
                    }
                    .foregroundStyle(AppColors.primaryForeground)
                    .frame(height: 44)
                    .frame(maxWidth: .infinity)
                    .background(AppColors.primary)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 5)
                    )
                    .opacity(0.7)

                } else {

                    PrimaryButton(
                        title: viewModel.isEditing
                            ? "Guardar cambios"
                            : "Guardar álbum",
                        action: {

                            Task {

                                await viewModel.saveAlbum(
                                    using: albumCatalog
                                )

                                if viewModel.isSaved {
                                    onSaveSuccess()
                                }
                            }
                        },
                        icon: "square.and.arrow.down"
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .background(AppColors.background)
    }
}

// MARK: - Preview

#Preview("Agregar álbum") {

    NavigationStack {

        AlbumFormView(
            viewModel: AlbumFormViewModel()
        )
    }
    .environmentObject(AlbumCatalogViewModel())
}
