import Foundation

enum TMDB {
    static let apiKey = "TU_API_KEY"

    static func get<T: Decodable>(_ path: String, query: [String: String] = [:]) async throws -> T {
        var parts = URLComponents(string: "https://api.themoviedb.org/3/" + path)!
        parts.queryItems = [URLQueryItem(name: "api_key", value: apiKey),
                            URLQueryItem(name: "language", value: "es-ES")]
            + query.map { URLQueryItem(name: $0.key, value: $0.value) }
        let (data, response) = try await URLSession.shared.data(from: parts.url!)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }

    static func list(_ path: String, type: String? = nil, query: [String: String] = [:]) async throws -> [Media] {
        let page: Page = try await get(path, query: query)
        return page.results.compactMap { item in
            var media = item
            if let type { media.mediaType = type }
            return ["movie", "tv"].contains(media.mediaType ?? "") ? media : nil
        }
    }

    static func image(_ path: String?, size: String = "w500") -> URL? {
        path.flatMap { URL(string: "https://image.tmdb.org/t/p/\(size)\($0)") }
    }
}
