import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var results: [Media] = []
    @State private var message = "Busca películas o series"

    var body: some View {
        NavigationStack {
            ScrollView {
                if results.isEmpty {
                    Text(message).foregroundStyle(.secondary).padding(.top, 60)
                }
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 105), spacing: 12)], spacing: 16) {
                    ForEach(results, id: \.key) { MediaCard(media: $0) }
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Buscar")
            .navigationDestination(for: Media.self) { DetailView(media: $0) }
            .searchable(text: $query, prompt: "Título")
            .task(id: query) { await search() }
        }
    }

    private func search() async {
        let text = query.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else {
            results = []
            message = "Busca películas o series"
            return
        }
        do {
            try await Task.sleep(nanoseconds: 400_000_000)
            let found = try await TMDB.list("search/multi", query: ["query": text])
            try Task.checkCancellation()
            results = found
            message = "Sin resultados"
        } catch {
            if !Task.isCancelled {
                results = []
                message = "Error al buscar. Inténtalo de nuevo."
            }
        }
    }
}
