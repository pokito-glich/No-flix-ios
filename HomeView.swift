import SwiftUI

struct HomeView: View {
    @State private var trending: [Media] = []
    @State private var series: [Media] = []
    @State private var error: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    if let error {
                        Text(error).foregroundStyle(.secondary)
                        Button("Reintentar") { Task { await load() } }
                    }
                    row("Películas en tendencia", trending)
                    row("Series populares", series)
                    Text("This product uses the TMDB API but is not endorsed or certified by TMDB.")
                        .font(.caption2).foregroundStyle(.secondary)
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("NoFlix")
            .navigationDestination(for: Media.self) { DetailView(media: $0) }
            .refreshable { await load() }
            .task { if trending.isEmpty { await load() } }
        }
    }

    private func row(_ title: String, _ items: [Media]) -> some View {
        VStack(alignment: .leading) {
            Text(title).font(.title3.bold())
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 12) {
                    ForEach(items, id: \.key) { MediaCard(media: $0).frame(width: 130) }
                }
            }
            .frame(minHeight: 240)
        }
    }

    private func load() async {
        do {
            async let movies = TMDB.list("trending/movie/week", type: "movie")
            async let shows = TMDB.list("tv/popular", type: "tv")
            (trending, series) = try await (movies, shows)
            error = nil
        } catch {
            self.error = "No se pudo cargar. Revisa tu conexión y la API key."
        }
    }
}
