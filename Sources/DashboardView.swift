import SwiftUI

private enum APStyle {
    static let background = Color(red: 0.075, green: 0.082, blue: 0.105)
    static let surface = Color(red: 0.13, green: 0.15, blue: 0.19)
    static let violet = Color(red: 0.46, green: 0.34, blue: 0.84)
    static let blue = Color(red: 0.22, green: 0.53, blue: 0.91)
    static let muted = Color(red: 0.65, green: 0.69, blue: 0.77)
}

struct DashboardView: View {
    @EnvironmentObject private var model: ProxyAppModel

    var body: some View {
        ZStack {
            APStyle.background.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    statusCard
                    addressCard
                    trafficCard
                    footer
                }
                .padding(20)
            }
        }
        .tint(APStyle.violet)
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 15).fill(
                    LinearGradient(colors: [APStyle.violet, APStyle.blue],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                Text("A").font(.system(size: 27, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            .frame(width: 48, height: 48)

            VStack(alignment: .leading, spacing: 3) {
                Text("AmneziaProxy").font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
                Text("LOCAL TELEGRAM GATEWAY")
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .tracking(1.3).foregroundStyle(APStyle.muted)
            }
            Spacer()
            Image(systemName: "gearshape")
                .font(.system(size: 19, weight: .medium))
                .foregroundStyle(APStyle.muted)
        }
        .padding(.top, 12)
    }

    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label("SERVICE STATUS", systemImage: "circle.hexagongrid.fill")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1).foregroundStyle(APStyle.muted)
                Spacer()
                Text(model.isRunning ? "ACTIVE" : "STOPPED")
                    .font(.system(size: 10, weight: .bold))
                    .padding(.horizontal, 10).padding(.vertical, 6)
                    .background(model.isRunning ? Color.green.opacity(0.16) : APStyle.violet.opacity(0.17))
                    .foregroundStyle(model.isRunning ? .green : Color(red: 0.72, green: 0.62, blue: 1))
                    .clipShape(Capsule())
            }
            Text(model.isRunning ? "Running" : "Ready to configure")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.white)
            Text(model.status)
                .font(.system(size: 13)).foregroundStyle(APStyle.muted)

            Button {
                model.isRunning ? model.stop() : model.start()
            } label: {
                HStack {
                    Image(systemName: model.isRunning ? "stop.fill" : "play.fill")
                    Text(model.isRunning ? "Stop service" : "Start service")
                }
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity).padding(.vertical, 15)
                .background(LinearGradient(colors: [APStyle.violet, APStyle.blue],
                                           startPoint: .leading, endPoint: .trailing))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding(20)
        .background(APStyle.surface, in: RoundedRectangle(cornerRadius: 22))
    }

    private var addressCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("LOCAL GATEWAY")
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("LAN address").font(.system(size: 12)).foregroundStyle(APStyle.muted)
                    Text("Not available yet").font(.system(size: 16, weight: .medium)).foregroundStyle(.white)
                }
                Spacer()
                Image(systemName: "network").font(.title2).foregroundStyle(APStyle.blue)
            }
        }
        .padding(18).background(APStyle.surface, in: RoundedRectangle(cornerRadius: 18))
    }

    private var trafficCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("TRAFFIC")
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("0 B").font(.system(size: 27, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                Text("transferred").font(.system(size: 12)).foregroundStyle(APStyle.muted)
            }
            HStack(spacing: 5) {
                Image(systemName: "arrow.down.circle.fill").foregroundStyle(APStyle.blue)
                Text("Download")
                Spacer()
                Image(systemName: "arrow.up.circle.fill").foregroundStyle(APStyle.violet)
                Text("Upload")
            }.font(.system(size: 11, weight: .medium)).foregroundStyle(APStyle.muted)
        }
        .padding(18).background(APStyle.surface, in: RoundedRectangle(cornerRadius: 18))
    }

    private var footer: some View {
        Text("LOCAL-FIRST • NO CLOUD ACCOUNT REQUIRED")
            .font(.system(size: 9, weight: .semibold)).tracking(1.1)
            .foregroundStyle(APStyle.muted.opacity(0.75))
            .frame(maxWidth: .infinity).padding(.top, 4)
    }

    private func sectionLabel(_ value: String) -> some View {
        Text(value).font(.system(size: 10, weight: .bold)).tracking(1.2)
            .foregroundStyle(APStyle.muted)
    }
}
