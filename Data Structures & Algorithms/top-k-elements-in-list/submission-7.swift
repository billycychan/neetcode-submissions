class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Count frequencies.
        let counts = nums.reduce(into: [Int: Int]()) { counts, num in
            counts[num, default: 0] += 1
        }

        // Group numbers by frequency.
        var buckets = Array(repeating: [Int](), count: nums.count + 1)

        for (num, frequency) in counts {
            buckets[frequency].append(num)
        }

        // Retrieve the k most frequent numbers.
        return Array(
            buckets.reversed()
                .lazy
                .flatMap { $0 }
                .prefix(k)
        )
    }
}