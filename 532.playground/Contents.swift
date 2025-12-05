func findPairs(_ nums: [Int], _ k: Int) -> Int {
//    let length = nums.count
//    var result: Set<Double> = []
//    for i in 0..<length - 1 {
//        for j in i+1..<length {
//            if abs(nums[i] - nums[j]) == k {
//                result.insert(Double(nums[i] + nums[j]) / 2.0)
//            }
//        }
//    }
//    return result.count

    var dict = [Int: Int]()
    for num in nums {
        dict[num, default: 0] += 1
    }
    var res = 0
    for (num, count) in dict {
        if k == 0 {
            if count > 1 {
                res += 1
            }
        } else {
            if dict[num - k] != nil {
                res += 1
            }
        }
    }
    return res
}

findPairs([3,1,4,1,5], 2)
findPairs([-1,0,0,1,0,0,-1], 1)
