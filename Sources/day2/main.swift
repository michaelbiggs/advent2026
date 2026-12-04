import Foundation

let defaultInput = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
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

func destinationsByDistance(_ char: Character) -> String {
    switch char {
    case "r": return "rvbgyo"
    case "o": return "orvbgy"
    case "y": return "yorvbg"
    case "g": return "gyorvb"
    case "b": return "bgyorv"
    case "v": return "vbgyor"
    default: return ""
    }
}

func removeFarthest(char: Character, destinations: inout String) -> Character? {
    let possibles = destinationsByDistance(char)
    var returnCharacter: Character?
    for possible in possibles {
        if let destIndex = destinations.firstIndex(of: possible) {
            returnCharacter = destinations.remove(at: destIndex)
            break
        }
    }
    return returnCharacter
}

func sortByDistance(
    program: String,
    moves: [[Int]],
    start: Character
) -> String {
    var returnProgram: String = ""
    var possibleDestinations = program.trimmingCharacters(in: .whitespacesAndNewlines)
    var currentCharacter = start
    
    while possibleDestinations.count > 0 {
        let newDestination = removeFarthest(
            char: currentCharacter,
            destinations: &possibleDestinations
        )
        returnProgram.append(newDestination!)
        currentCharacter = newDestination!
    }
    
    return returnProgram
}

let moves: [[Int]] = buildMoveTable()
var currentLetter: Character = Character("r")

//let part1 = false
//
//let program = part1 ? contents : sortByDistance(
//program: contents,
//moves: moves,
//start: currentLetter
//)

let program = contents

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
