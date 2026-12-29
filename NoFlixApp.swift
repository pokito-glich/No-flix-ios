import SwiftUI

@main
struct NoFlixApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView().tabItem { Label("Inicio", systemImage: "film") }
                SearchView().tabItem { Label("Buscar", systemImage: "magnifyingglass") }
            }
            .tint(.red)
            .preferredColorScheme(.dark)
        }
    }
}
