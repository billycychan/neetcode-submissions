struct NumFreq: Comparable {
    let num: Int
    let freq: Int

    // Compare elements primarily by frequency
    static func < (lhs: NumFreq, rhs: NumFreq) -> Bool {
        if lhs.freq == rhs.freq {
            return lhs.num < rhs.num
        }

        return lhs.freq < rhs.freq
    }
}

class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Count the frequency of each number
        var count = [Int: Int]()

        for num in nums {
            count[num, default: 0] += 1
        }

        // Maintain a heap containing the k most frequent elements
        var heap: Heap<NumFreq> = []

        for (num, freq) in count {
            heap.insert(NumFreq(num: num, freq: freq))

            // Remove the least frequent element if the heap exceeds k
            if heap.count > k {
                heap.removeMin()
            }
        }

        // Extract the numbers from the remaining heap elements
        var res = [Int]()

        while !heap.isEmpty {
            res.append(heap.removeMin().num)
        }

        return res
    }
}