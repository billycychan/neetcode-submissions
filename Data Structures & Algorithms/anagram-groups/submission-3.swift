class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        // Map each sorted string to its group of anagrams
        var res = [String: [String]]()

        for s in strs {
            // Sort the characters to create a common key
            let sorted = String(s.sorted())

            // Append the original string to its anagram group
            // Create an empty array if the key does not exist
            res[sorted, default: []].append(s)
        }

        // Return all anagram groups
        return Array(res.values)
    }
}