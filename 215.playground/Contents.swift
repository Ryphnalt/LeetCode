func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
    var numMap = [Int: Int]()
    var numTmp = 0
    var level = 1
    for num in nums {
        if num > numTmp {
            if numMap.values.contains(num) {
                for (key, value) in numMap {
                    if num == value {
                        let levelTmp = key + 1
                        if let mapNum = numMap[levelTmp] {
                            numMap[levelTmp] = num
                            numMap[levelTmp + 1] = mapNum
                        } else {
                            numMap[levelTmp] = num
                        }
                    }
                }
            } else {
                numMap[level] = num
            }
        } else if num < numTmp {
            numMap[level] = num
        }
        level = numMap.count + 1
        numTmp = num
    }
    print(numMap)
    return numMap[k] ?? 0
}

//numMap[1] = 3
//numMap[2] = 3
//numMap[3] = 2
//numMap[4] = 2
//numMap[5] = 1

findKthLargest([3,2,3,1,2,4], 1)
//findKthLargest([3,2,3,1,2,4,5,5,6], 4)
