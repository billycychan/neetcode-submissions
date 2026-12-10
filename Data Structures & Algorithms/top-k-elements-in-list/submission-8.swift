class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Step 1: Count the frequency of each number.
        // Key: Number
        // Value: Frequency
        var counts: [Int: Int] = [:]

        for number in nums {
            counts[number, default: 0] += 1
        }

        // Step 2: Group numbers by frequency.
        // Index: Frequency
        // Value: Numbers with that frequency
        var buckets = [[Int]](repeating: [], count: nums.count + 1)

        for (number, frequency) in counts {
            buckets[frequency].append(number)
        }

        // Step 3: Retrieve the k most frequent numbers.
        return Array(
            buckets.reversed()              // Highest frequency first
                .lazy                       // Evaluate on demand
                .flatMap { numbers in numbers } // Flatten buckets
                .prefix(k)                  // Take the first k numbers
        )
    }
}