import Foundation

struct BlindLevel: Identifiable, Codable, Equatable {
    let id: UUID
    var smallBlind: Int
    var bigBlind: Int
    var duration: Int // seconds
    var isBreak: Bool

    init(id: UUID = UUID(), smallBlind: Int, bigBlind: Int, duration: Int = 900, isBreak: Bool = false) {
        self.id = id
        self.smallBlind = smallBlind
        self.bigBlind = bigBlind
        self.duration = duration
        self.isBreak = isBreak
    }

    var displayText: String {
        if isBreak {
            return "休息"
        }
        return "\(smallBlind)/\(bigBlind)"
    }
}
