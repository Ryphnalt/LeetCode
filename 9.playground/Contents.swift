func isPalindrome(_ x: Int) -> Bool {
    guard x >= 0 else { return false }
    guard x > 9 else { return true }
    var xCopy = x, reverse = 0
    while xCopy != 0 {
        let remainder: Int
        (xCopy, remainder) = xCopy.quotientAndRemainder(dividingBy: 10)
        reverse = reverse * 10 + remainder
    }
    return reverse == x
}

isPalindrome(121)
