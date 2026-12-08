class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var indices = [Int: Int]()
        
        for (i, n) in nums.enumerated() {
            let diff = target - n 

            // Check if the complement has been seen before.
            if let j = indices[diff] {
                // Return the indices of the two numbers.
                return [j, i]
            }
            
            // Store the current number after the lookup
            // to avoid using the same element twice.
            indices[n] = i 
        }

        return []
    }
}
