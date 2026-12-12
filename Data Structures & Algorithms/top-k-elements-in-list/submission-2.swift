import HeapModule

class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Count how many times each number appears.
        var counts: [Int: Int] = [:]
        for num in nums {
            counts[num, default: 0] += 1
        }

        // Keep up to k candidates, with the least frequent one at the minimum.
        var heap: Heap<NumFreq> = []

        for (num, freq) in counts {
            heap.insert(NumFreq(num: num, freq: freq))
            if heap.count > k {
                // Drop the least frequent candidate to keep only the best k so far.
                _ = heap.removeMin()
            }
        }

        // Collect the remaining numbers. The answer can be in any order.
        var result: [Int] = []
        while !heap.isEmpty {
            let entry = heap.removeMin()
            result.append(entry.num)
        }

        return result
    }
}

private struct NumFreq: Comparable {
    let num: Int
    let freq: Int

    static func < (lhs: NumFreq, rhs: NumFreq) -> Bool {
        // Compare frequencies first. Use the number to break ties.
        if lhs.freq == rhs.freq {
            return lhs.num < rhs.num
        }
        return lhs.freq < rhs.freq
    }
}