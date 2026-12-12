import Foundation

@MainActor
final class ProxyAppModel: ObservableObject {
    @Published private(set) var isRunning = false
    @Published private(set) var status = "Not running"
    @Published private(set) var localAddress = "Waiting for network"
    @Published private(set) var transferredBytes: UInt64 = 0

    // Placeholder lifecycle only. No proxy listener or Telegram transport is
    // started by this first scaffold.
    func start() {
        status = "Core not configured"
        isRunning = false
    }

    func stop() {
        status = "Not running"
        isRunning = false
    }
}
