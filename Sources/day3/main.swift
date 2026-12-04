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

/*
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
*/

struct Point: Hashable { let x: Int; let y: Int }
var trees: [Point] = []
var squares: Set<Set<Point>> = Set()

for i in 0..<lines.count {
    let chars = Array(lines[i])
    let indices = chars.indices.filter { chars[$0] == "#" }
    for index in indices {
        trees.append(Point(x: i, y: index))
    }
}

let potentialCorners: Set<Point> = Set(trees)
for treePair in trees.combinations(ofCount: 2) {
    let firstPoint = treePair.first!
    let secondPoint = treePair.last!
    
    let step = (secondPoint.x - firstPoint.x, secondPoint.y - firstPoint.y)
    let stepRotateLeft = (-step.1, step.0)
    let stepRotateUp = (step.1, -step.0)
    
    let rotateLeftFirstPoint = Point(
        x: firstPoint.x + stepRotateLeft.0,
        y: firstPoint.y + stepRotateLeft.1
    )
    
    let rotateLeftSecondPoint = Point(
        x: secondPoint.x + stepRotateLeft.0,
        y: secondPoint.y + stepRotateLeft.1
    )
    
    if potentialCorners.contains(rotateLeftFirstPoint) &&
        potentialCorners.contains(rotateLeftSecondPoint) {
        let newSquare = Set([firstPoint, secondPoint, rotateLeftFirstPoint, rotateLeftSecondPoint])
        squares.insert(newSquare)
    }
    
    let rotateUpFirstPoint = Point(
        x: firstPoint.x + stepRotateUp.0,
        y: firstPoint.y + stepRotateUp.1
    )
    
    let rotateUpSecondPoint = Point(
        x: secondPoint.x + stepRotateUp.0,
        y: secondPoint.y + stepRotateUp.1
    )

    if potentialCorners.contains(rotateUpFirstPoint) &&
        potentialCorners.contains(rotateUpSecondPoint) {
        let newSquare = Set([firstPoint, secondPoint, rotateUpFirstPoint, rotateUpSecondPoint])
        squares.insert(newSquare)
    }
}

print(squares.count)
