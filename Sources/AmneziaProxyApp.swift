import SwiftUI

@main
struct AmneziaProxyApp: App {
    @StateObject private var model = ProxyAppModel()

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(model)
                .preferredColorScheme(.dark)
        }
    }
}
