import SwiftUI

/// Точка входу в застосунок.
/// SwiftUI автоматично створює вікно з ContentView під час запуску.
@main
struct HelloWorldLab1App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
