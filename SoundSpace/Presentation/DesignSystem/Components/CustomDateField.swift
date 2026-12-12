//
//  CustomDateField.swift
//  SoundSpace
//
//  Created by Alumno on 28/11/26.
//


import SwiftUI

struct CustomDateField: View {

    let title: String

    @Binding var date: Date

    @State private var showCalendar = false

    // MARK: - Date Format

    private var formattedDate: String {

        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_PE")
        formatter.dateFormat = "dd/MM/yyyy"

        return formatter.string(from: date)
    }

    // MARK: - Body

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(AppTypography.secondary)
                .foregroundStyle(AppColors.mutedForeground)

            Button {

                showCalendar = true

            } label: {

                HStack(spacing: 8) {

                    Text(formattedDate)
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.foreground)

                    Spacer(minLength: 0)

                    Image(systemName: "calendar")
                        .font(.system(size: 16))
                        .foregroundStyle(AppColors.mutedForeground)
                }
                .padding(.horizontal, 12)
                .frame(height: 44)
                .frame(maxWidth: .infinity)
                .background(AppColors.input)
                .clipShape(
                    RoundedRectangle(cornerRadius: 5)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(AppColors.border, lineWidth: 1)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel(title)
            .accessibilityValue(formattedDate)
            .popover(isPresented: $showCalendar) {

                VStack(spacing: 16) {

                    DatePicker(
                        title,
                        selection: $date,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.graphical)
                    .labelsHidden()
                    .tint(AppColors.accent)
                    .environment(
                        \.locale,
                        Locale(identifier: "es_PE")
                    )

                    Button("Listo") {
                        showCalendar = false
                    }
                    .font(AppTypography.button)
                    .foregroundStyle(AppColors.accent)
                }
                .padding(16)
                .frame(width: 320)
                .background(AppColors.background)
                .preferredColorScheme(.dark)
                .presentationCompactAdaptation(.popover)
            }
        }
    }
}

// MARK: - Preview

private struct CustomDateFieldPreview: View {

    @State private var date = Date()

    var body: some View {

        CustomDateField(
            title: "Fecha de salida",
            date: $date
        )
        .padding(20)
        .frame(maxHeight: .infinity, alignment: .top)
        .background(AppColors.background)
    }
}

#Preview {
    CustomDateFieldPreview()
}
