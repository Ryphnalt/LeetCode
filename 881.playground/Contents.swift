func numRescueBoats(_ people: [Int], _ limit: Int) -> Int {
    var total = 0
    var dic = [Int: Int]()
    for weight in people {
        if var w = dic[weight] {
            w += 1
            dic[weight] = w
        } else {
            dic[weight] = 1
        }
    }
    while dic.count > 0 {
        guard var c = dic[weight], c > 0 else {
            continue
        }
        if weight == limit {
            total += 1
            c -= 1
            dic[weight] = c
        } else if limit - weight > 0 {
            if var c2 = dic[limit - weight], c2 > 0 {
                total += 1
                c2 -= 1
                dic[limit - weight] = c2
                c -= 1
                dic[weight] = c
            } else {
                print(dic)
                total += 1
                c -= 1
                dic[weight] = c
            }
        }
    }
    
    return total
}

func countWeight(_ dic: [Int: Int], _ limit: Int, _ current: Int) -> Int {
    let start = current + 1
    
    for (weight, onBoard) in dic {
    }
    for i in start..<people.count {
        if people[i] == limit {
            return i
        }
    }
    return -1
}

numRescueBoats([1,2], 3)
