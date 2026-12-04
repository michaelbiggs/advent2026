import Foundation
import Algorithms

let defaultInput = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
    .appendingPathComponent("../../inputs/day3.txt")
    .standardized.path
let path = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : defaultInput

let contents: String
do {
    contents = try String(contentsOfFile: path, encoding: .utf8)
} catch {
    print("Error reading file")
    exit(1)
}

var squareCount = 0
let lines = contents.split(separator: "\n")
for i in 0..<lines.count {
    let chars = Array(lines[i])
    let indices = chars.indices.filter { chars[$0] == "#" }
    for pair in indices.combinations(ofCount: 2) {
        let topLeftIndex = Int(pair.first!)
        let topRightIndex = Int(pair.last!)
        let dist = topRightIndex - topLeftIndex + 1
        
        if lines.count >= i+dist {
            if Array(lines[i+dist-1])[topLeftIndex] == "#" &&
                Array(lines[i+dist-1])[topRightIndex] == "#" {
                squareCount += 1
            }
        }
    }
}
print(squareCount)
