//func buildArray(_ nums: [Int]) -> [Int] {
//    var numsTmp = [Int]()
//    for (index, _) in nums.enumerated() {
//        numsTmp.append(nums[nums[index]])
//    }
//    return numsTmp
//}
//
//
//buildArray([0,2,1,5,3,4])
//buildArray([5,0,1,2,3,4])

func buildArray2( _ nums: inout [Int]) -> [Int] {
    for i in 0..<nums.count {
        nums[i] = nums[i] + (nums[nums[i]] % 1000) * 1000
    }
    for i in 0..<nums.count {
        nums[i] = nums[i] / 1000
    }
    print(nums)
    return nums
}

var input = [0,2,1,5,3,4]
buildArray2(&input)

0 + (0 % 1000) * 1000 = 0
2 + (1 % 1000) * 1000 = 1002
1 + (2 % 1000) * 1000 = 2001
5 + (4 % 1000) * 1000 = 4005
3 + (5 % 1000) * 1000 = 5003
4 + (3 % 1000) * 1000 = 3004

[0, 1002, 2001, 4005, 5003, 3004]
//
//[0, 1, 2, 4, 5, 3]
