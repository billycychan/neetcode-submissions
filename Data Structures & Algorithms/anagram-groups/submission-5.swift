class Solution {
    typealias Word = String
    typealias Frequency = Int
    typealias CharacterSignature = [Frequency]

    func groupAnagrams(_ strs: [Word]) -> [[Word]] {
        // Example: strs = ["eat", "tea", "tan", "ate", "nat", "bat"]

        // Key: Character frequency signature
        // Value: Words with the same signature
        var groups: [CharacterSignature: [Word]] = [:]

        let letterA: Character = "a"

        for word in strs {
            // Step 1: Initialize character frequencies.
            // Index: Letter (0 = a, 1 = b, ..., 25 = z)
            // Value: Frequency of that letter
            var counts: CharacterSignature = Array(repeating: 0, count: 26)

            // Step 2: Count character frequencies.
            for character in word {
                let index = Int(character.asciiValue!) - Int(letterA.asciiValue!)
                counts[index] += 1
            }

            // Example: "eat" → a: 1, e: 1, t: 1
            // "eat", "tea", and "ate" have identical signatures.

            // Step 3: Group words by their character signature.
            // Example: signature of "eat" → ["eat", "tea", "ate"]
            groups[counts, default: []].append(word)
        }

        // Step 4: Retrieve all anagram groups.
        // Example: [["eat", "tea", "ate"], ["tan", "nat"], ["bat"]]
        return Array(groups.values)
    }
}