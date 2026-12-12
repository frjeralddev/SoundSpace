//
//  LoginViewModel.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import Foundation
import Combine

final class LoginViewModel: BaseViewModel {

    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published private(set) var authSession: AuthSession?
    private let loginUseCase: LoginUseCase
    
    init(loginUseCase: LoginUseCase = LoginUseCase(
        authRepository: APIAuthRepository()
    )) {
        self.loginUseCase = loginUseCase
    }

    func login() {
        Task {
            isLoading = true
            errorMessage = nil

            defer {
                isLoading = false
            }

            do {
                let session = try await loginUseCase.execute(
                    email: email,
                    password: password
                )

                authSession = session
                do {
                    let savedToken = try KeychainTokenStorage().readToken()

                    if savedToken == session.token {
                        print("✅ Token guardado correctamente en Keychain")
                    } else {
                        print("❌ El token no coincide")
                    }

                } catch {
                    print("❌ Error al recuperar el token: \(error)")
                }
                isAuthenticated = true

            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
