import Foundation

struct PresetStructures {
    static let all: [BlindStructure] = [
        standard,
        turbo,
        deepStack,
        hyperTurbo,
    ]

    static let standard = BlindStructure(
        name: "标准赛",
        levels: [
            BlindLevel(smallBlind: 25, bigBlind: 50, duration: 900),
            BlindLevel(smallBlind: 50, bigBlind: 100, duration: 900),
            BlindLevel(smallBlind: 75, bigBlind: 150, duration: 900),
            BlindLevel(smallBlind: 100, bigBlind: 200, duration: 900),
            BlindLevel(smallBlind: 0, bigBlind: 0, duration: 600, isBreak: true),
            BlindLevel(smallBlind: 150, bigBlind: 300, duration: 900),
            BlindLevel(smallBlind: 200, bigBlind: 400, duration: 900),
            BlindLevel(smallBlind: 300, bigBlind: 600, duration: 900),
            BlindLevel(smallBlind: 400, bigBlind: 800, duration: 900),
            BlindLevel(smallBlind: 0, bigBlind: 0, duration: 600, isBreak: true),
            BlindLevel(smallBlind: 500, bigBlind: 1000, duration: 900),
            BlindLevel(smallBlind: 750, bigBlind: 1500, duration: 900),
            BlindLevel(smallBlind: 1000, bigBlind: 2000, duration: 900),
            BlindLevel(smallBlind: 1500, bigBlind: 3000, duration: 900),
        ],
        isPreset: true
    )

    static let turbo = BlindStructure(
        name: "快速赛",
        levels: [
            BlindLevel(smallBlind: 25, bigBlind: 50, duration: 600),
            BlindLevel(smallBlind: 50, bigBlind: 100, duration: 600),
            BlindLevel(smallBlind: 75, bigBlind: 150, duration: 600),
            BlindLevel(smallBlind: 100, bigBlind: 200, duration: 600),
            BlindLevel(smallBlind: 0, bigBlind: 0, duration: 300, isBreak: true),
            BlindLevel(smallBlind: 150, bigBlind: 300, duration: 600),
            BlindLevel(smallBlind: 200, bigBlind: 400, duration: 600),
            BlindLevel(smallBlind: 300, bigBlind: 600, duration: 600),
            BlindLevel(smallBlind: 500, bigBlind: 1000, duration: 600),
            BlindLevel(smallBlind: 750, bigBlind: 1500, duration: 600),
            BlindLevel(smallBlind: 1000, bigBlind: 2000, duration: 600),
        ],
        isPreset: true
    )

    static let deepStack = BlindStructure(
        name: "深筹赛",
        levels: [
            BlindLevel(smallBlind: 10, bigBlind: 25, duration: 1200),
            BlindLevel(smallBlind: 25, bigBlind: 50, duration: 1200),
            BlindLevel(smallBlind: 25, bigBlind: 75, duration: 1200),
            BlindLevel(smallBlind: 50, bigBlind: 100, duration: 1200),
            BlindLevel(smallBlind: 0, bigBlind: 0, duration: 600, isBreak: true),
            BlindLevel(smallBlind: 75, bigBlind: 150, duration: 1200),
            BlindLevel(smallBlind: 100, bigBlind: 200, duration: 1200),
            BlindLevel(smallBlind: 150, bigBlind: 300, duration: 1200),
            BlindLevel(smallBlind: 200, bigBlind: 400, duration: 1200),
            BlindLevel(smallBlind: 0, bigBlind: 0, duration: 600, isBreak: true),
            BlindLevel(smallBlind: 300, bigBlind: 600, duration: 1200),
            BlindLevel(smallBlind: 400, bigBlind: 800, duration: 1200),
            BlindLevel(smallBlind: 500, bigBlind: 1000, duration: 1200),
            BlindLevel(smallBlind: 750, bigBlind: 1500, duration: 1200),
        ],
        isPreset: true
    )

    static let hyperTurbo = BlindStructure(
        name: "超快赛",
        levels: [
            BlindLevel(smallBlind: 25, bigBlind: 50, duration: 180),
            BlindLevel(smallBlind: 50, bigBlind: 100, duration: 180),
            BlindLevel(smallBlind: 75, bigBlind: 150, duration: 180),
            BlindLevel(smallBlind: 100, bigBlind: 200, duration: 180),
            BlindLevel(smallBlind: 150, bigBlind: 300, duration: 180),
            BlindLevel(smallBlind: 200, bigBlind: 400, duration: 180),
            BlindLevel(smallBlind: 300, bigBlind: 600, duration: 180),
            BlindLevel(smallBlind: 500, bigBlind: 1000, duration: 180),
            BlindLevel(smallBlind: 750, bigBlind: 1500, duration: 180),
            BlindLevel(smallBlind: 1000, bigBlind: 2000, duration: 180),
        ],
        isPreset: true
    )
}
