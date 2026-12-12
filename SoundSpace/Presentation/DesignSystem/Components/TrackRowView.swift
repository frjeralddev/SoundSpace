//
//  TrackRowView.swift.swift
//  SoundSpace
//
//  Created by Alumno on 5/12/26.
//

import SwiftUI

struct TrackRowView: View {

    // MARK: - Properties

    let trackNumber: Int
    let title: String
    let duration: Int

    // MARK: - Formatted Values

    private var formattedTrackNumber: String {

        String(format: "%02d", trackNumber)
    }

    private var formattedDuration: String {

        let minutes = duration / 60
        let seconds = duration % 60

        return String(
            format: "%d:%02d",
            minutes,
            seconds
        )
    }

    // MARK: - Body

    var body: some View {

        HStack(spacing: 16) {

            Text(formattedTrackNumber)
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
                .monospacedDigit()
                .frame(width: 24, alignment: .leading)

            Text(title)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.foreground)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )

            Text(formattedDuration)
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)
                .monospacedDigit()
        }
        .padding(.vertical, 12)
    }
}

// MARK: - Preview

#Preview("Track Rows") {

    VStack(alignment: .leading, spacing: 24) {

        Text("Canciones")
            .font(AppTypography.title)
            .foregroundStyle(AppColors.foreground)

        VStack(spacing: 0) {

            TrackRowView(
                trackNumber: 1,
                title: "Órbita lenta",
                duration: 252
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            TrackRowView(
                trackNumber: 2,
                title: "Desierto lunar",
                duration: 228
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            TrackRowView(
                trackNumber: 3,
                title: "Sal y viento",
                duration: 301
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            TrackRowView(
                trackNumber: 4,
                title: "Medianoche clara",
                duration: 273
            )

            Rectangle()
                .fill(AppColors.border)
                .frame(height: 1)

            TrackRowView(
                trackNumber: 5,
                title: "Regreso",
                duration: 237
            )
        }

        Spacer()
    }
    .padding(24)
    .frame(
        maxWidth: .infinity,
        maxHeight: .infinity
    )
    .background(AppColors.background)
}
