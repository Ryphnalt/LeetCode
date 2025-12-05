//func isSubsequence(_ s: String, _ t: String) -> Bool {
//    var cur = 0
//    let arr = Array(s)
//    for char in t {
//        if char == arr[cur] {
//            cur += 1
//            if cur == s.count {
//                return true
//            }
//        }
//    }
//    return false
//}
//
//isSubsequence("bb", "ahbgdc")


//func equationsPossible(_ equations: [String]) -> Bool {
//    var dic = [String: Int]()
//    var i = 1
//    for equation in equations {
//        let e = Array(equation)
//        let a = String(e[0])
//        let b = String(e[3])
//        if e[1] == "=" {
//            if let itemA = dic[a], let itemB = dic[b], itemA != itemB {
//                return false
//            } else {
//                if dic[a] == nil { dic[a] = i }
//                dic[b] = dic[a]
//            }
//            print(dic)
//        } else {
//            if a == b {
//                return false
//            } else if let itemA = dic[a], let itemB = dic[b], itemA == itemB {
//                return false
//            } else {
//                if let dicA = dic[a] {
//                    dic[b] = dicA + 1
//                } else {
//                    dic[a] = i + 1
//                    dic[b] = i + 2
//                }
//            }
//            print(dic)
//        }
//    }
//    return true
//}

//equationsPossible(["c==c","f!=a","f==b","b==c"])


func scoreOfParentheses(_ s: String) -> Int {
    var stack = [String]()
    var score = 0
    for parentheses in s {
        if parentheses == "(" {
            stack.append(String(parentheses))
            continue
        } else {
            var top = stack.removeLast()
            var ops = [Int]()
            while top != "(" {
                ops.append(Int(top)!)
                top = stack.removeLast()
            }
            let total = ops.reduce(0, +)
            let value = max(1, total*2)
            stack.append(String(value))
        }
    }
    score = stack.map { Int($0)! }.reduce(0, +)
    return score

//    var score = 0
//    var stack = [Int]()
//
//    for char in s {
//        if char == "(" {
//            stack.append(score)
//            print(score)
//            score = 0
//        } else {
//            score = stack.removeLast() + max(2*score, 1)
//            print(score)
//        }
//    }
//    return score



//    var arr = Array(s), val = 0, res = 0
//    for i in 0 ..< arr.count {
//        if arr[i] == "(" {
//            val += 1
//        } else {
//            val -= 1
//            if arr[i-1] == "(" {
//                res = res + 1 << val
//                print(1 << val)
////                print(res)
//            }
//        }
//    }
//    return res
}

scoreOfParentheses("(()(()))")
