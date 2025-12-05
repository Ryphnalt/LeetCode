func find132pattern(_ nums: [Int]) -> Bool {
//    guard nums.count > 2 else {
//        return false
//    }
//    var result1 = false
//    var result2 = false
//    for (j, num) in nums.enumerated() {
//        if j > 0, j < nums.count - 1 {
//            print("j:\(num)")
//            for i in 0..<j {
//                if num > nums[i] {
//                    print("i:\(nums[i])")
//                    result1 = true
//                    for k in j+1..<nums.count {
//                        print("k:\(nums[k])")
//                        if num > nums[k], nums[k] > nums[i] {
//                            result2 = true
//                            break
//                        }
//                    }
//                    if result2 {
//                        break
//                    }
//                }
//            }
//        }
//    }
//    return result1 && result2

    //return false if less than 3
    guard nums.count > 2 else { return false }

    //In order to find 132, we can find 231 reversely
    //_mid: 2, _max: 3, _min: 1
    //if we find _mid first, then _max, finally _min return true

    //descending order stack, all the numbers stored in the stack is greater than _mid,
    //if _mid is not equal to inital value(here is Int.min), stack must include _max.
    var stack: [Int] = []
    var _mid = Int.min

    //traverse array reversly to find 231
    for i in stride(from: nums.count - 1, through: 0, by: -1) {
        print("i:\(nums[i])")
        print("j:\(_mid)")
        //Each time we step in, we compare num with _mid, if num is less than _mid, that is mean we find the _min. Inital _mid is Int.min.
        if nums[i] < _mid { return true }

        //if stack is not empty and num is greater than top element, pop all elements in stack that less than num. Assign the max element in popped elements to _mid.Push the num in stack. At here, we find the _mid, and we know _max is arleady show up, what we will do is to find the _min. During the process of finding the _min, we might update _mid if new _mid is greater.
        while !stack.isEmpty && nums[i] > stack.last! {
            _mid = max(_mid, stack.removeLast())
        }

        stack.append(nums[i])
    }
    return false
}

find132pattern([-1,3,2,0])
