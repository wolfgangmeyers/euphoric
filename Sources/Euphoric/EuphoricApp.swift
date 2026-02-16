import SwiftUI

@main
struct EuphoricApp: App {
    @StateObject private var sleepManager = SleepManager()

    init() {
        NSApplication.shared.setActivationPolicy(.accessory)
    }

    var body: some Scene {
        MenuBarExtra {
            MenuContent(sleepManager: sleepManager)
        } label: {
            Image(systemName: sleepManager.isActive ? "bolt.fill" : "bolt.slash")
        }
    }
}

struct MenuContent: View {
    @ObservedObject var sleepManager: SleepManager

    var body: some View {
        if sleepManager.isActive {
            Section {
                if sleepManager.selectedDuration != .indefinite {
                    Text("Remaining: \(sleepManager.remainingFormatted)")
                } else {
                    Text("Session: Indefinite")
                }

                Button("Stop") {
                    sleepManager.deactivate()
                }
            }
        } else {
            Section("Start Session") {
                ForEach(SessionDuration.allCases) { duration in
                    Button(duration.rawValue) {
                        sleepManager.activate(duration: duration)
                    }
                }
            }
        }

        Divider()

        Toggle(
            "Prevent Display Sleep",
            isOn: Binding(
                get: { sleepManager.preventDisplaySleep },
                set: { _ in sleepManager.toggleDisplaySleep() }
            )
        )

        Divider()

        Button("Quit") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q")
    }
}
