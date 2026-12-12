
import SwiftUI

struct AlbumCardView<Overlay: View>: View {

    let cover: String
    let title: String
    let artist: String
    let action: () -> Void
    let overlay: Overlay

    init(
        cover: String,
        title: String,
        artist: String,
        action: @escaping () -> Void,
        @ViewBuilder overlay: () -> Overlay = { EmptyView() }
    ) {
        self.cover = cover
        self.title = title
        self.artist = artist
        self.action = action
        self.overlay = overlay()
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {

            Button(action: action) {
                VStack(alignment: .leading, spacing: 6) {

                    Image(cover)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .aspectRatio(1, contentMode: .fit)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 5)
                        )

                    Text(title)
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.foreground)
                        .lineLimit(1)

                    Text(artist)
                        .font(AppTypography.secondary)
                        .foregroundStyle(AppColors.mutedForeground)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)

            overlay
                .padding(8)
        }
    }
}


#Preview {
    HStack(alignment: .top, spacing: 16) {

        AlbumCardView(
            cover: "Album1",
            title: "Random Access Memories",
            artist: "Daft Punk",
            action: {}
        )

        AlbumCardView(
            cover: "Album5",
            title: "Flower Boy",
            artist: "Tyler, The Creator",
            action: {},
            overlay: {
                IconButton(
                    icon: "heart",
                    action: {},
                    iconColor: AppColors.primary,
                    backgroundColor: AppColors.secondary,
                    size: 32
                )
            }
        )
    }
    .padding()
    .background(AppColors.background)
}
