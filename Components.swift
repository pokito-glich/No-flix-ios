import SwiftUI

struct Poster: View {
    let url: URL?
    var body: some View {
        Color.white.opacity(0.08)
            .aspectRatio(2/3, contentMode: .fit)
            .overlay {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Image(systemName: "film").foregroundStyle(.secondary)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct MediaCard: View {
    let media: Media
    var body: some View {
        NavigationLink(value: media) {
            VStack(alignment: .leading, spacing: 6) {
                Poster(url: TMDB.image(media.posterPath))
                Text(media.displayTitle).font(.caption.bold()).lineLimit(1)
                Label(media.rating, systemImage: "star.fill")
                    .font(.caption2).foregroundStyle(.yellow)
            }
        }
        .buttonStyle(.plain)
    }
}
