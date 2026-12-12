//
//  TrackFormRowView.swift
//  SoundSpace
//
//  Created by Alumno on 28/11/26.
//

import SwiftUI

struct TrackFormRowView: View {
    
    let trackNumber: Int
        @Binding var title: String
        @Binding var duration: String
        let onRemove: () -> Void
        var canRemove: Bool = true
    
    
    var body: some View {
        
        HStack(spacing: 8) {

            Text("\(trackNumber)")
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
                .frame(width: 20)

            TextField(
                "Título",
                text: $title,
                prompt: Text("Título")
                    .foregroundColor(AppColors.mutedForeground)
            )
            .font(AppTypography.body)
            .foregroundStyle(AppColors.foreground)
            .padding(.horizontal, 8)
            .frame(height: 36)
            .background(AppColors.input)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(AppColors.border, lineWidth: 1)
            }

            TextField(
                "Seg",
                text: $duration,
                prompt: Text("Seg")
                    .foregroundColor(AppColors.mutedForeground)
            )
            .font(AppTypography.body)
            .foregroundStyle(AppColors.foreground)
            .keyboardType(.numberPad)
            .multilineTextAlignment(.center)
            .frame(width: 60, height: 36)
            .background(AppColors.input)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(AppColors.border, lineWidth: 1)
            }

            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 14))
                    .foregroundStyle(AppColors.mutedForeground)
                    .frame(width: 28, height: 36)
            }
            .buttonStyle(.plain)
            .disabled(!canRemove)
            .opacity(canRemove ? 1 : 0.3)
        }
        .padding(8)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 5))
        .overlay {
            RoundedRectangle(cornerRadius: 5)
                .stroke(AppColors.border, lineWidth: 1)
        }
    }
}

// MARK: - Preview

private struct TrackFormRowPreview: View {

    @State private var title = "Speak to Me"
    @State private var duration = "70"

    var body: some View {

        VStack(spacing: 12) {

            TrackFormRowView(
                trackNumber: 1,
                title: $title,
                duration: $duration,
                onRemove: {},
                canRemove: false
            )

            TrackFormRowView(
                trackNumber: 2,
                title: .constant("Breathe (In the Air)"),
                duration: .constant("163"),
                onRemove: {}
            )

            TrackFormRowView(
                trackNumber: 3,
                title: .constant(""),
                duration: .constant(""),
                onRemove: {}
            )
        }
        .padding(20)
        .frame(maxHeight: .infinity)
        .background(AppColors.background)
    }
}

#Preview {
    TrackFormRowPreview()
}

