//
//  EditAlbumView.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import SwiftUI

struct EditAlbumView: View {

    let album: Album

    @StateObject private var viewModel: AlbumFormViewModel

    @Environment(\.dismiss) private var dismiss

    init(album: Album) {
        self.album = album

        _viewModel = StateObject(
            wrappedValue: AlbumFormViewModel(albumToEdit: album)
        )
    }

    var body: some View {
        AlbumFormView(viewModel: viewModel) {
            dismiss()
        }
    }
}
