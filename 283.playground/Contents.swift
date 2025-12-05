func moveZeroes(_ nums: inout [Int]) {
    for (index, num) in nums.enumerated() {
        if num == 0 {
            nums.remove(at: index)
            nums.append(0)
        }
    }
//    let zeroCount = nums.count
//    nums = nums.filter { $0 != 0}
//    for _ in 0..<(zeroCount - nums.count) {
//        nums.append(0)
//    }
}


var test = [0,1,0,3,12]
moveZeroes(&test)
