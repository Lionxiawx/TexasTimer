import Foundation

struct BlindStructure: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var levels: [BlindLevel]
    var isPreset: Bool

    init(id: UUID = UUID(), name: String, levels: [BlindLevel] = [], isPreset: Bool = false) {
        self.id = id
        self.name = name
        self.levels = levels
        self.isPreset = isPreset
    }

    var totalDuration: TimeInterval {
        levels.reduce(0) { $0 + Double($1.duration) }
    }

    var levelCount: Int {
        levels.filter { !$0.isBreak }.count
    }
}
