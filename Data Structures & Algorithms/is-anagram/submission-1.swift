class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        if s.count != t.count {
            return false
        }

        var countS = [Character: Int]()
        var countT = [Character: Int]()

        let sArray = Array(s)
        let tArray = Array(t)

        for i in 0..<s.count {
            let sCurrent = sArray[i]
            let tCurrent = tArray[i]
    
            countS[sCurrent, default: 0] += 1
            countT[tCurrent, default: 0] += 1
        }

        return countS == countT
    }
}
