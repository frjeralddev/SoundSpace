    //
    //  LoginUseCase.swift
    //  SoundSpace
    //
    //  Created by Alumno on 14/11/26.
    //

    import Foundation

    final class LoginUseCase {
        
        private let authRepository: any AuthRepository //Propiedad que nos permitirá utilizar cualquier componente que cumpla con el contrato AuthRepository.
        
        init(authRepository: any AuthRepository) {
            self.authRepository = authRepository
        } //El inicializador recibe el repositorio desde fuera y lo guarda en nuestra propiedad.
        
        
        func execute (email: String, password: String) async throws -> AuthSession{ //Devuelve AuthSession si todo sale correctamente.
            
            let session = try await authRepository.login(
                email: email,
                password: password
            ) //Solicitamos el login al repositorio
            
            return session //Devolvemos la sesión obtenida.
            
        } //operación que otro componente utilizará para iniciar sesión. func execute (email: String, password: String)
        
    }
