func strStr(_ haystack: String, _ needle: String) -> Int {
    if needle.count < 1 {
        return 0
    }
    if needle.count > haystack.count {
        return -1
    }
    let arr = Array(haystack)
    let nee = Array(needle)
    for i in 0...arr.count-nee.count {
        if Array(arr[i..<i+nee.count]) == nee {
            return i
        }
    }
    return -1
}


strStr("hello", "ll")
