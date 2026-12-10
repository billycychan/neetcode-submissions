class Solution {
    typealias Number = Int
    typealias Frequency = Int

    func topKFrequent(_ nums: [Number], _ k: Int) -> [Number] {
        // Example: nums = [4, 4, 4, 7, 7, 8, 9], k = 2

        // Step 1: Count the frequency of each number.
        // Key: Number
        // Value: Frequency
        // Example: [4: 3, 7: 2, 8: 1, 9: 1]
        var counts: [Number: Frequency] = [:]

        for number in nums {
            counts[number, default: 0] += 1
        }

        // Step 2: Group numbers by frequency.
        // Index: Frequency
        // Value: Numbers with that frequency
        // Example: [[], [8, 9], [7], [4], [], [], [], []]
        var buckets = [[Number]](repeating: [], count: nums.count + 1)

        for (number, frequency) in counts {
            buckets[frequency].append(number)
        }

        // Step 3: Retrieve the k most frequent numbers.
        return Array(
            buckets.reversed()                  // [[], [], [], [], [4], [7], [8, 9], []]
                .lazy                           // Evaluate on demand
                .flatMap { $0 }                 // [4, 7, 8, 9]
                .prefix(k)                      // [4, 7]
        )
    }
}