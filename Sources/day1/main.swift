import Foundation

let contents: String
do {
    contents = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
} catch {
    print("Error reading file")
    exit(1)
}

let lines = contents.split(separator: "\n", omittingEmptySubsequences: false)
    .map { $0.trimmingCharacters(in: .whitespaces) }
    .filter { !$0.isEmpty }

var nums: [Int: Int] = [:]
lines.compactMap(Int.init).forEach { nums[$0] = nums[$0, default: 0] + 1 }
// part 1 use >; part 2 use <
let countTuples: [(Int, Int)] = Array(nums.keys.map { ($0, nums[$0]!) }.sorted(by: { $0.1 > $1.1 }))
print(countTuples.prefix(3).map { $0.0 }.reduce(1, *))
