import Foundation
import IOKit
import IOKit.pwr_mgt

enum SessionDuration: String, CaseIterable, Identifiable {
    case thirtyMin = "30 Minutes"
    case oneHour = "1 Hour"
    case twoHours = "2 Hours"
    case fourHours = "4 Hours"
    case indefinite = "Indefinite"

    var id: String { rawValue }

    var seconds: TimeInterval? {
        switch self {
        case .thirtyMin: return 30 * 60
        case .oneHour: return 60 * 60
        case .twoHours: return 2 * 60 * 60
        case .fourHours: return 4 * 60 * 60
        case .indefinite: return nil
        }
    }
}

@MainActor
final class SleepManager: ObservableObject {
    @Published var isActive = false
    @Published var preventDisplaySleep = true
    @Published var remainingSeconds: TimeInterval = 0
    @Published var selectedDuration: SessionDuration = .indefinite

    private var assertionID: IOPMAssertionID = 0
    private var hasAssertion = false
    private var timer: Timer?

    var remainingFormatted: String {
        let mins = Int(remainingSeconds) / 60
        let secs = Int(remainingSeconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }

    func activate(duration: SessionDuration) {
        deactivate()
        selectedDuration = duration

        let assertionType = preventDisplaySleep
            ? kIOPMAssertionTypeNoDisplaySleep as CFString
            : kIOPMAssertionTypeNoIdleSleep as CFString

        let result = IOPMAssertionCreateWithName(
            assertionType,
            IOPMAssertionLevel(kIOPMAssertionLevelOn),
            "Euphoric keep-awake session" as CFString,
            &assertionID
        )

        guard result == kIOReturnSuccess else { return }
        hasAssertion = true
        isActive = true

        if let seconds = duration.seconds {
            remainingSeconds = seconds
            startTimer()
        } else {
            remainingSeconds = 0
        }
    }

    func deactivate() {
        timer?.invalidate()
        timer = nil

        if hasAssertion {
            IOPMAssertionRelease(assertionID)
            hasAssertion = false
            assertionID = 0
        }

        isActive = false
        remainingSeconds = 0
    }

    func toggleDisplaySleep() {
        preventDisplaySleep.toggle()
        if isActive {
            activate(duration: selectedDuration)
        }
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                if self.remainingSeconds <= 1 {
                    self.deactivate()
                } else {
                    self.remainingSeconds -= 1
                }
            }
        }
    }
}
