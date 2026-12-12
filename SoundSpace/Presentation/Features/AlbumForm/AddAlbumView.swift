//
//  AddAlbumView.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import SwiftUI

struct AddAlbumView: View {

    @StateObject private var viewModel = AlbumFormViewModel()

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        AlbumFormView(viewModel: viewModel) {
            dismiss()
        }
    }
}
