import SwiftUI

struct ConfigurationView: View {
    @State private var structure: BlindStructure = BlindStructure(name: "我的比赛")
    @State private var showPresetPicker = false
    @State private var showAddLevel = false
    @State private var editingLevel: BlindLevel?
    @State private var editingLevelIndex: Int?

    var onStart: (BlindStructure) -> Void

    var body: some View {
        NavigationStack {
            Form {
                // 比赛名称
                Section("比赛名称") {
                    TextField("名称", text: $structure.name)
                }

                // 预设模板
                Section("预设模板") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(PresetStructures.all) { preset in
                                Button {
                                    structure = BlindStructure(
                                        name: structure.name.isEmpty ? preset.name : structure.name,
                                        levels: preset.levels,
                                        isPreset: false
                                    )
                                } label: {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(preset.name)
                                            .font(.headline)
                                        Text("\(preset.levelCount) 个级别")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                        Text(formatDuration(preset.totalDuration))
                                            .font(.caption2)
                                            .foregroundStyle(.tertiary)
                                    }
                                    .padding(12)
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                // 盲注级别列表
                Section {
                    if structure.levels.isEmpty {
                        ContentUnavailableView(
                            "暂无级别",
                            systemImage: "list.bullet",
                            description: Text("添加盲注级别或选择预设模板")
                        )
                    } else {
                        ForEach(Array(structure.levels.enumerated()), id: \.element.id) { index, level in
                            BlindLevelRow(level: level, index: index)
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    editingLevel = level
                                    editingLevelIndex = index
                                }
                        }
                        .onDelete { offsets in
                            structure.levels.remove(atOffsets: offsets)
                        }
                        .onMove { from, to in
                            structure.levels.move(fromOffsets: from, toOffset: to)
                        }
                    }
                } header: {
                    if !structure.levels.isEmpty {
                        HStack {
                            Text("盲注级别")
                            Spacer()
                            Text(formatDuration(structure.totalDuration))
                                .textCase(.none)
                        }
                    }
                }

                // 添加级别按钮
                Section {
                    Button {
                        let lastLevel = structure.levels.last(where: { !$0.isBreak })
                        let newSB = (lastLevel?.bigBlind ?? 50) / 2
                        let newBB = lastLevel?.bigBlind ?? 100
                        let newLevel = BlindLevel(smallBlind: newSB, bigBlind: newBB, duration: 900)
                        editingLevel = newLevel
                        editingLevelIndex = nil
                    } label: {
                        Label("添加盲注级别", systemImage: "plus.circle")
                    }

                    Button {
                        let breakLevel = BlindLevel(smallBlind: 0, bigBlind: 0, duration: 600, isBreak: true)
                        editingLevel = breakLevel
                        editingLevelIndex = nil
                    } label: {
                        Label("添加休息", systemImage: "cup.and.saucer")
                    }
                }

                // 开始按钮
                Section {
                    Button {
                        onStart(structure)
                    } label: {
                        Text("开始比赛")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(structure.levels.isEmpty)
                    .buttonStyle(.borderedProminent)
                }
            }
            .navigationTitle("比赛设置")
            .sheet(item: $editingLevel) { level in
                LevelEditView(level: level) { savedLevel in
                    if let index = editingLevelIndex {
                        structure.levels[index] = savedLevel
                    } else {
                        structure.levels.append(savedLevel)
                    }
                    editingLevel = nil
                    editingLevelIndex = nil
                }
            }
        }
    }

    private func formatDuration(_ seconds: TimeInterval) -> String {
        let hours = Int(seconds) / 3600
        let minutes = (Int(seconds) % 3600) / 60
        if hours > 0 {
            return "\(hours)小时\(minutes)分钟"
        }
        return "\(minutes)分钟"
    }
}

struct BlindLevelRow: View {
    let level: BlindLevel
    let index: Int

    var body: some View {
        HStack {
            Text("\(index + 1)")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(width: 24)

            if level.isBreak {
                Image(systemName: "cup.and.saucer")
                    .foregroundStyle(.orange)
                Text("休息")
                    .foregroundStyle(.orange)
            } else {
                Image(systemName: "circle.fill")
                    .font(.caption2)
                    .foregroundStyle(.green)
                Text("\(level.smallBlind) / \(level.bigBlind)")
                    .font(.body.monospacedDigit())
            }

            Spacer()

            Text(formatDuration(level.duration))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }

    private func formatDuration(_ seconds: Int) -> String {
        let minutes = seconds / 60
        if seconds % 60 == 0 {
            return "\(minutes)分钟"
        }
        return "\(minutes):\(String(format: "%02d", seconds % 60))"
    }
}

struct LevelEditView: View {
    @State var level: BlindLevel
    var onSave: (BlindLevel) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                if !level.isBreak {
                    Section("盲注") {
                        HStack {
                            Text("小盲")
                            Spacer()
                            TextField("SB", value: $level.smallBlind, format: .number)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 80)
                        }
                        HStack {
                            Text("大盲")
                            Spacer()
                            TextField("BB", value: $level.bigBlind, format: .number)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 80)
                        }
                    }
                }

                Section("时长") {
                    Picker("分钟", selection: $level.duration) {
                        ForEach([5, 10, 15, 20, 25, 30, 45, 60], id: \.self) { minutes in
                            Text("\(minutes) 分钟").tag(minutes * 60)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle(level.isBreak ? "休息" : "盲注级别")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") { onSave(level) }
                }
            }
        }
    }
}

#Preview {
    ConfigurationView { _ in }
}
