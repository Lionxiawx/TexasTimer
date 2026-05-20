import SwiftUI
import Combine
import AVFoundation

class TournamentManager: ObservableObject {
    @Published var structure: BlindStructure
    @Published var currentLevelIndex: Int = 0
    @Published var remainingSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var isFinished: Bool = false

    private var timer: Timer?
    private let tickSoundID: SystemSoundID = 1057   // Tock
    private let finalSoundID: SystemSoundID = 1394  // Rearm

    /// 倒计时多少秒开始播放声音
    let countdownAlertSeconds = 5

    init(structure: BlindStructure) {
        self.structure = structure
        if let firstLevel = structure.levels.first {
            self.remainingSeconds = firstLevel.duration
        }
    }

    var currentLevel: BlindLevel? {
        guard currentLevelIndex < structure.levels.count else { return nil }
        return structure.levels[currentLevelIndex]
    }

    var nextLevel: BlindLevel? {
        let nextIndex = currentLevelIndex + 1
        guard nextIndex < structure.levels.count else { return nil }
        return structure.levels[nextIndex]
    }

    var progress: Double {
        guard let level = currentLevel, level.duration > 0 else { return 0 }
        return 1.0 - Double(remainingSeconds) / Double(level.duration)
    }

    var timeDisplay: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var isOnBreak: Bool {
        currentLevel?.isBreak ?? false
    }

    func start() {
        guard !isFinished else { return }
        isRunning = true
        UIApplication.shared.isIdleTimerDisabled = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func pause() {
        isRunning = false
        UIApplication.shared.isIdleTimerDisabled = false
        timer?.invalidate()
        timer = nil
    }

    func resume() {
        start()
    }

    func stop() {
        pause()
        reset()
    }

    func reset() {
        currentLevelIndex = 0
        isFinished = false
        if let firstLevel = structure.levels.first {
            remainingSeconds = firstLevel.duration
        } else {
            remainingSeconds = 0
        }
    }

    func skipToNextLevel() {
        advanceLevel()
    }

    private func tick() {
        guard remainingSeconds > 0 else {
            advanceLevel()
            return
        }

        // 倒计时最后5秒播放声音
        if remainingSeconds <= countdownAlertSeconds {
            if remainingSeconds == 1 {
                // 最后一秒：清脆提示音
                AudioServicesPlaySystemSound(finalSoundID)
            } else {
                // 5-2秒：普通滴答声
                AudioServicesPlaySystemSound(tickSoundID)
            }
        }

        remainingSeconds -= 1
    }

    private func advanceLevel() {
        let nextIndex = currentLevelIndex + 1
        guard nextIndex < structure.levels.count else {
            pause()
            isFinished = true
            return
        }
        currentLevelIndex = nextIndex
        remainingSeconds = structure.levels[nextIndex].duration
    }
}
