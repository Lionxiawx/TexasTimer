import SwiftUI

struct TimerView: View {
    @ObservedObject var manager: TournamentManager
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var onEnd: () -> Void

    private var isLandscape: Bool {
        verticalSizeClass == .compact
    }

    var body: some View {
        if isLandscape {
            landscapeLayout
        } else {
            portraitLayout
        }
    }

    // MARK: - 竖屏布局

    private var portraitLayout: some View {
        VStack(spacing: 0) {
            Spacer()

            currentLevelHeader
                .padding(.bottom, 8)

            timerDisplay
                .padding(.bottom, 16)

            progressBar
                .padding(.horizontal, 40)
                .padding(.bottom, 32)

            blindInfoCards
                .padding(.horizontal, 24)
                .padding(.bottom, 32)

            Spacer()

            controlButtons
                .padding(.bottom, 40)
        }
        .background(backgroundGradient)
    }

    // MARK: - 横屏布局

    private var landscapeLayout: some View {
        HStack(spacing: 0) {
            VStack(spacing: 12) {
                currentLevelHeader
                timerDisplay
                progressBar
                    .padding(.horizontal, 40)
            }
            .frame(maxWidth: .infinity)

            VStack(spacing: 24) {
                blindInfoCards
                controlButtons
            }
            .frame(maxWidth: .infinity)
            .padding(.trailing, 24)
        }
        .padding(.vertical, 16)
        .background(backgroundGradient)
    }

    // MARK: - 组件

    private var currentLevelHeader: some View {
        VStack(spacing: 4) {
            if manager.isOnBreak {
                Label("休息", systemImage: "cup.and.saucer")
                    .font(.title2.bold())
                    .foregroundStyle(.orange)
            } else if let level = manager.currentLevel {
                Text("第 \(manager.currentLevelIndex + 1) 级")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))
                Text(level.displayText)
                    .font(.title3.bold().monospacedDigit())
                    .foregroundStyle(.white)
            }

            if manager.isFinished {
                Text("比赛结束")
                    .font(.title2.bold())
                    .foregroundStyle(.red)
            }
        }
    }

    private var timerDisplay: some View {
        Text(manager.timeDisplay)
            .font(.system(size: isLandscape ? 100 : 96, weight: .bold, design: .monospaced))
            .foregroundStyle(.white)
            .shadow(color: .black.opacity(0.3), radius: 4)
            .contentTransition(.numericText())
            .animation(.default, value: manager.timeDisplay)
    }

    private var progressBar: some View {
        ProgressView(value: manager.progress)
            .tint(manager.isOnBreak ? .orange : .green)
            .scaleEffect(y: 3)
    }

    private var blindInfoCards: some View {
        HStack(spacing: 16) {
            // 当前盲注
            VStack(spacing: 8) {
                Text("当前盲注")
                    .font(.caption.bold())
                    .foregroundStyle(.white.opacity(0.6))
                if let level = manager.currentLevel, !level.isBreak {
                    HStack(spacing: 4) {
                        blindChip(value: level.smallBlind, label: "小盲")
                        Text("/")
                            .foregroundStyle(.white.opacity(0.5))
                        blindChip(value: level.bigBlind, label: "大盲")
                    }
                } else {
                    Text("休息")
                        .font(.title3)
                        .foregroundStyle(.orange)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 16))

            // 下一级别盲注
            VStack(spacing: 8) {
                Text("下一级别")
                    .font(.caption.bold())
                    .foregroundStyle(.white.opacity(0.6))
                if let next = manager.nextLevel {
                    if next.isBreak {
                        Text("休息")
                            .font(.title3)
                            .foregroundStyle(.orange)
                    } else {
                        HStack(spacing: 4) {
                            blindChip(value: next.smallBlind, label: "小盲")
                            Text("/")
                                .foregroundStyle(.white.opacity(0.5))
                            blindChip(value: next.bigBlind, label: "大盲")
                        }
                    }
                } else {
                    Text("--")
                        .font(.title3)
                        .foregroundStyle(.white.opacity(0.3))
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private func blindChip(value: Int, label: String) -> some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(.title2.bold().monospacedDigit())
                .foregroundStyle(.white)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.5))
        }
    }

    private var controlButtons: some View {
        HStack(spacing: 24) {
            // 停止
            Button {
                manager.stop()
                onEnd()
            } label: {
                Image(systemName: "stop.fill")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.red.opacity(0.8))
                    .clipShape(Circle())
            }

            // 播放/暂停
            Button {
                if manager.isRunning {
                    manager.pause()
                } else {
                    if manager.isFinished {
                        manager.reset()
                    }
                    manager.start()
                }
            } label: {
                Image(systemName: manager.isRunning ? "pause.fill" : "play.fill")
                    .font(.title)
                    .foregroundStyle(.white)
                    .frame(width: 72, height: 72)
                    .background(manager.isRunning ? Color.orange.opacity(0.8) : Color.green.opacity(0.8))
                    .clipShape(Circle())
            }

            // 跳过
            Button {
                manager.skipToNextLevel()
            } label: {
                Image(systemName: "forward.fill")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.blue.opacity(0.8))
                    .clipShape(Circle())
            }
        }
    }

    private var backgroundGradient: some View {
        LinearGradient(
            colors: [
                Color(red: 0.05, green: 0.05, blue: 0.15),
                Color(red: 0.1, green: 0.1, blue: 0.25),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

#Preview {
    TimerView(
        manager: TournamentManager(structure: PresetStructures.standard)
    ) {}
}
