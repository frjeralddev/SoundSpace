//
//  ContentView.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//


import SwiftUI

struct ContentView: View {

    @State private var isAuthenticated = false

    var body: some View {

        Group {
            if isAuthenticated {

                MainTabView()

            } else {

                LoginView(
                    onLoginSuccess: {
                        isAuthenticated = true
                    }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
