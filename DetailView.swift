import SwiftUI

struct DetailView: View {
    let media: Media
    @State private var details: Details?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Poster(url: TMDB.image(media.posterPath)).frame(width: 220, height: 330)
                Text(media.displayTitle).font(.title.bold()).multilineTextAlignment(.center)
                HStack(spacing: 16) {
                    Label(media.rating, systemImage: "star.fill").foregroundStyle(.yellow)
                    Text(media.year)
                    if let minutes = details?.runtime, minutes > 0 { Text("\(minutes) min") }
                    if let seasons = details?.numberOfSeasons { Text("Temporadas: \(seasons)") }
                }
                .font(.subheadline)
                if let details {
                    Text(details.genres.map(\.name).joined(separator: " · "))
                        .font(.caption).foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("Sinopsis").font(.headline)
                    Text(media.overview.flatMap { $0.isEmpty ? nil : $0 } ?? "Sinopsis no disponible.")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
        }
        .background(Color.black)
        .navigationBarTitleDisplayMode(.inline)
        .task { details = try? await TMDB.get("\(media.mediaType ?? "movie")/\(media.id)") }
    }
}
