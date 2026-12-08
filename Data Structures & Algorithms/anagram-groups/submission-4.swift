class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        // Map character frequencies to groups of anagrams
        var res = [[Int]: [String]]()
        let letterA: Character = "a"

        for s in strs {
            // Initialize a frequency array for 26 lowercase letters
            var count = [Int](repeating: 0, count: 26)

            // Count the occurrences of each character
            for c in s {
                // Convert the character to an index from 0 to 25
                let index = Int(c.asciiValue!) - Int(letterA.asciiValue!)
                count[index] += 1
            }

            // Group strings with identical character frequencies
            res[count, default: []].append(s)
        }

        // Return all anagram groups
        return Array(res.values)
    }
}