//
//  HomeViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation
import Combine

@MainActor
final class HomeViewModel: BaseViewModel {

    @Published private(set) var albums: [Album] = []

    private let getAlbumsUseCase: GetAlbumsUseCase

    init(getAlbumsUseCase: GetAlbumsUseCase = GetAlbumsUseCase(
        albumRepository: APIAlbumRepository()
    )) {
        self.getAlbumsUseCase = getAlbumsUseCase
    }

    func loadAlbums() {
        Task {
            isLoading = true
            errorMessage = nil

            defer {
                isLoading = false
            }

            do {
                albums = try await getAlbumsUseCase.execute()
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
