//Symbol       Value
//I             1
//V             5
//X             10
//L             50
//C             100
//D             500
//M             1000
func romanToInt(_ s: String) -> Int {
    let dic: [Character: Int] = ["I":1, "V":5, "X":10, "L":50, "C":100, "D":500, "M":1000]
    let chars = Array(s)
    var result = 0
    for i in 0..<chars.count {
        guard let num = dic[chars[i]] else {
            break
        }
        guard let num2 = dic[chars[i+1]] else {
            break
        }
        if i < chars.count - 1, num < num2 {
            result -= num
        }
        result += num
    }
    return result
}

romanToInt("MCMXCIV")
