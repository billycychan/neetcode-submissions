class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {

        // Map each number to its frequency
        var count = [Int: Int]()

        // Create buckets indexed by frequency
        var freq = [[Int]](repeating: [], count: nums.count + 1)

        // Count the frequency of each number
        for num in nums {
            count[num, default: 0] += 1
        }

        // Group numbers by their frequency
        for (num, cnt) in count {
            freq[cnt].append(num)
        }

        // Store the top k frequent elements
        var res = [Int]()

        // Traverse buckets from highest to lowest frequency
        for i in stride(from: freq.count - 1, through: 1, by: -1) {

            // Iterate through numbers with the same frequency
            for num in freq[i] {
                res.append(num)

                // Return once k elements have been collected
                if res.count == k {
                    return res
                }
            }
        }

        return res
    }
}