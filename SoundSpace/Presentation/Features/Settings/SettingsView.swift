//
//  SettingsView.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import SwiftUI

struct SettingsView: View {
    
    @State private var showAboutModal = false
    @State private var showLogoutConfirmation = false

    var body: some View {
        
        ScrollView(showsIndicators: false)  {
            
            
            VStack(alignment: .leading ,spacing: 0) {
                Text("Ajustes").font(AppTypography.largeTitle)
                                .foregroundStyle(AppColors.foreground)
                                .padding(.bottom, 24)
                
                NavigationLink{
                    AddAlbumView()
                } label: {
                    SettingsRowView(
                        icon: "plus.circle",
                        title: "Agregar álbum"
                    )
                }.buttonStyle(.plain)

                
                NavigationLink{
                    EditAlbumListView()
                } label: {
                    SettingsRowView(
                        icon: "pencil",
                        title: "Gestionar álbumes"
                    )
                }.buttonStyle(.plain)
                

                SettingsRowView(
                    icon: "moon",
                    title: "Apariencia",
                    value: "Oscuro"
                )

                SettingsRowView(
                    icon: "person",
                    title: "Cuenta"
                )
                
                Button {
                    showAboutModal = true
                } label: {
                    SettingsRowView(
                        icon: "info.circle",
                        title: "Acerca de SoundSpace"
                    )
                }.buttonStyle(.plain)

                SettingsRowView(
                    icon: "doc.text",
                    title: "Versión",
                    value: "1.0.0",
                    hideChevron: true
                )
                
                Button {
                    showLogoutConfirmation = true
                } label: {
                    SettingsRowView(
                        icon: "rectangle.portrait.and.arrow.right",
                        title: "Cerrar sesión",
                        isDestructive: true,
                        hideChevron: true
                    )
                }
                .buttonStyle(.plain)
                .padding(.top, 16)
                
                Text("Hecho para amantes de los álbumes · v1.0.0")
                    .font(AppTypography.secondary)
                    .foregroundStyle(AppColors.mutedForeground)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 32)
                    .padding(.bottom, 32)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            
            }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColors.background)
            .navigationBarTitleDisplayMode(.inline)
            .alert(
                       "Acerca de SoundSpace",
                       isPresented: $showAboutModal
                   ) {
                       Button("Entendido", role: .cancel) {}
                   } message: {
                       Text("SoundSpace es un proyecto académico de desarrollo de software")
                   }

                   // MARK: - Logout Confirmation

                   .alert(
                       "¿Cerrar sesión?",
                       isPresented: $showLogoutConfirmation
                   ) {
                       Button("Cancelar", role: .cancel) {}

                       Button("Cerrar sesión", role: .destructive) {
                       }
                   }
               }
           }

    
        
