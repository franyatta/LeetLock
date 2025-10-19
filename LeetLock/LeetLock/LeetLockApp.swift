import SwiftUI

@main
struct LeetLockApp: App {
    @StateObject private var appBlocker = AppBlockerManager()
    @StateObject private var problemManager = ProblemManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appBlocker)
                .environmentObject(problemManager)
        }
    }
}
