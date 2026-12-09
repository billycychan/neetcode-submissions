class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Count the frequency of each number
        var count = [Int: Int]()
        for n in nums {
            count[n, default: 0] += 1
        }

        // Convert the dictionary into (frequency, number) tuples
        var arr = [(Int, Int)]()
        for (num, cnt) in count {
            arr.append((cnt, num))
        }

        // Sort the tuples by frequency in ascending order
        arr.sort { $0.0 < $1.0 }

        // Extract the k most frequent numbers from the end
        var res = [Int]()
        while res.count < k {
            res.append(arr.removeLast().1)
        }

        return res
    }
}