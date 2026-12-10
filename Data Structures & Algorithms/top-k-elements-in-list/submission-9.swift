class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var dictNums: [Int: Int] = [:]
        
        for number in nums {
            dictNums[number, default: 0] += 1
        }

        return dictNums
                    .sorted { $0.value > $1.value}
                    .prefix(k)
                    .map{ $0.key }
    }
}