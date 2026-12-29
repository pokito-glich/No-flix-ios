import Foundation

struct Media: Decodable, Hashable, Identifiable {
    let id: Int
    let title: String?
    let name: String?
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double?
    let releaseDate: String?
    let firstAirDate: String?
    var mediaType: String?

    var displayTitle: String { title ?? name ?? "Sin título" }
    var year: String { String((releaseDate ?? firstAirDate ?? "").prefix(4)) }
    var rating: String { String(format: "%.1f", voteAverage ?? 0) }
    var key: String { "\(mediaType ?? "movie")-\(id)" }
}

struct Page: Decodable { let results: [Media] }

struct Details: Decodable {
    struct Genre: Decodable { let name: String }
    let genres: [Genre]
    let runtime: Int?
    let numberOfSeasons: Int?
}
