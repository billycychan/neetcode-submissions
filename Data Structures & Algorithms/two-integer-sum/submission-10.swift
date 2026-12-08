class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var indices = [Int: Int]()
        
        for (i, n) in nums.enumerated() {
            let diff = target - n 
            if let j = indices[diff] {
                return [j, i]
            }

            indices[n] = i 
        }

        return []
    }
}
