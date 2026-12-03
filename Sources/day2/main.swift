import Foundation

// Default to inputs/day1.txt in the package, found relative to this source file.
let defaultInput = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()          // Sources/day1
    .appendingPathComponent("../../inputs/day2.txt")
    .standardized.path
let path = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : defaultInput

let contents: String
do {
    contents = try String(contentsOfFile: path, encoding: .utf8)
} catch {
    print("Error reading file")
    exit(1)
}

func buildMoveTable() -> [[Int]] {
    return [
  // r  o  y  g  b  v
    [6, 1, 2, 3, 4, 5], // r
    [5, 6, 1, 2, 3, 4], // o
    [4, 5, 6, 1, 2, 3], // y
    [3, 4, 5, 6, 1, 2], // g
    [2, 3, 4, 5, 6, 1], // b
    [1, 2, 3, 4, 5, 6], // v
    ]
}

func letterToIndex(_ char: Character) -> Int {
    switch char {
    case "r": return 0
    case "o": return 1
    case "y": return 2
    case "g": return 3
    case "b": return 4
    case "v": return 5
    default: return -1
    }
}

let moves: [[Int]] = buildMoveTable()
var program = contents
var currentLetter: Character = Character("r")

func sortByDistance(_ program: inout String) {
    
}

sortByDistance(&program)

var moveCount = 0
program.forEach { nextLetter in
    let currentIndex = letterToIndex(currentLetter)
    let nextIndex = letterToIndex(nextLetter)
    if currentIndex != -1 && nextIndex != -1 {
        moveCount += moves[currentIndex][nextIndex]
        currentLetter = nextLetter
    }
}
print(moveCount)
