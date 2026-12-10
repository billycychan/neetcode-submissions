class Solution {
    typealias Number = Int
    typealias Frequency = Int

    func topKFrequent(_ nums: [Number], _ k: Int) -> [Number] {
        // Step 1: Count frequencies.
        // Key: Number | Value: Frequency
        var counts: [Number: Frequency] = [:]

        for number in nums {
            counts[number, default: 0] += 1
        }

        // Step 2: Group numbers by frequency.
        // Index: Frequency | Value: Numbers
        var buckets = [[Number]](repeating: [], count: nums.count + 1)

        for (number, frequency) in counts {
            buckets[frequency].append(number)
        }

        // Step 3: Retrieve the k most frequent numbers.
        return Array(
            buckets.reversed()
                .lazy
                .flatMap { numbers in numbers }
                .prefix(k)
        )
    }
}