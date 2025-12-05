func minCostToMoveChips(_ position: [Int]) -> Int {
    var dic = [Int: Int]()
    for num in position {
        if let num = dic[num] {
            dic[num] = num + 1
        } else {
            dic[num] = 1
        }
    }
    var cost = []
    for (key, value) in dic {
        if let num = dic[key + 2] {
            cost.append()
        } else if let num = dic[key - 2] {
            cost += 0
        } else if let num = dic[key + 1] {
            cost += num
        } else if let num = dic[key - 1] {
            cost += num
        }
    }
    return cost
}

minCostToMoveChips([2,2,2,3,3])
