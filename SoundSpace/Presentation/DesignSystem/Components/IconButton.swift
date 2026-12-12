//
//  IconButton.swift
//  SoundSpace
//
//  Created by Alumno on 13/11/26.
//

import SwiftUI

struct IconButton: View {
    let icon: String
    let action: () -> Void
    let iconColor: Color
    let backgroundColor: Color?
    let borderColor: Color?
    let size: CGFloat
    
    init(
        icon: String,
        action: @escaping () -> Void,
        iconColor: Color = AppColors.foreground,
        backgroundColor: Color? = nil,
        borderColor: Color? = nil,
        size: CGFloat = 44
    ) {
        self.icon = icon
        self.action = action
        self.iconColor = iconColor
        self.backgroundColor = backgroundColor
        self.borderColor = borderColor
        self.size = size
    }
    
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(iconColor)
                .frame(width: size, height: size)
                .background {
                    if let backgroundColor = backgroundColor {
                        Circle()
                            .fill(backgroundColor)
                    }
                }
                .overlay {
                    if let borderColor = borderColor {
                        Circle()
                            .stroke(borderColor, lineWidth: 1)
                    }
                }
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
    }
}


#Preview {
    VStack(spacing: 24) {

        IconButton(
            icon: "waveform",
            action: {},
            iconColor: AppColors.primary,
            backgroundColor: AppColors.secondary,
            size: 44
        )

        IconButton(
            icon: "xmark",
            action: {},
            iconColor: AppColors.foreground,
            backgroundColor: AppColors.secondary,
            borderColor: AppColors.border,
            size: 44
        )

        IconButton(
            icon: "chevron.left",
            action: {},
            iconColor: AppColors.mutedForeground,
            size: 44
        )
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColors.background)
}

