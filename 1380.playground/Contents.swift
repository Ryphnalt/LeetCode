func luckyNumbers (_ matrix: [[Int]]) -> [Int] {
    var result = [Int]()
    var minArray = [Int]()
    for arr in matrix {
        if let min = arr.min() {
            minArray.append(min)
        }
    }
    print(minArray)
    var newMatrix = [[Int]]()
    for i in 0..<matrix.count {
        var newArray = [Int]()
        for j in 0..<matrix[i].count {
            newArray.append(matrix[j][i])
        }
        newMatrix.append(newArray)
    }
    print(newMatrix)
    var maxArray = [Int]()
    for arr in newMatrix {
        if let max = arr.max() {
            maxArray.append(max)
        }
    }
    print(maxArray)
    var dic1 = [Int: Int]()
    minArray.forEach {
        dic1[$0] = 1
    }
    maxArray.forEach {
        if dic1[$0] == 1 {
            result.append($0)
        }
    }
    return result
}


[1,9,15] 15
[10,3,16] 16
[4,8,17] 17
[2,7,12] 12

luckyNumbers([[1,10,4,2],[9,3,8,7],[15,16,17,12]])

[15,16,17,12]
[1,3,12]
