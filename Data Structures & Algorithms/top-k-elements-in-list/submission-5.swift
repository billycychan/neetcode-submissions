class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Count how many times each number appears.
        var counts: [Int: Int] = [:]
        for num in nums {
            counts[num, default: 0] += 1
        }

        // Sort the distinct numbers by count, highest first.
        let sortedEntries = counts.sorted { $0.value > $1.value }

        // Take the number from each of the first k entries.
        var result: [Int] = []
        for index in 0..<k {
            let number = sortedEntries[index].key
            result.append(number)
        }

        return result
    }
}