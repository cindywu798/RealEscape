import SwiftUI

@main
struct RealEscapeApp: App {
    @StateObject private var store = RealEscapeStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
        }
    }
}
