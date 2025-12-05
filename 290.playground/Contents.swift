func wordPattern(_ pattern: String, _ s: String) -> Bool {
    let stringArr = s.split(separator: " ").map {
        "\($0)"
    }
    let patternArr = Array(pattern).map {
        "\($0)"
    }
    guard stringArr.count == patternArr.count else {
        return false
    }
    let stringSet = Set(stringArr)
    let patternSet = Set(patternArr)
    guard stringSet.count == patternSet.count else {
        return false
    }
    var dictionary = [String: String]()
    for (i, char) in stringArr.enumerated() {
        let string = patternArr[i]
        if let text = dictionary[string], text != char {
            return false
        } else {
            dictionary[string] = char
        }
    }
    return true
}

wordPattern("abba", "dog cat cat dog")
wordPattern("abba", "dog cat cat fish")
wordPattern("aaaa", "dog cat cat dog")
wordPattern("aba", "cat cat cat dog")
wordPattern("aba", "dog cat cat")
wordPattern("abba", "dog dog dog dog")



