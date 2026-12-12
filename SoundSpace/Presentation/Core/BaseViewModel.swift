//
//  BaseViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 14/11/26.
//

import Combine


class BaseViewModel: ObservableObject {

    @Published var isLoading = false
    @Published var errorMessage: String? = nil

}
