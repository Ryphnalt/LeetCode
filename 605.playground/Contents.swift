func canPlaceFlowers(_ flowerbed: [Int], _ n: Int) -> Bool {
    var flowers = flowerbed
    var num = n
    for j in 0..<flowers.count {
        if flowers[j] == 0 {
            print(j)
            if j == 0, flowers.count == 1 {
                flowers[j] = 1
                num -= 1
                break
            } else if j == 0, flowers[j + 1] == 0 {
                flowers[j] = 1
                num -= 1
                break
            } else if j == flowers.count - 1, flowers[j - 1] == 0 {
                flowers[j] = 1
                num -= 1
                break
            } else if flowers[j + 1] == 0, flowers[j - 1] == 0 {
                flowers[j] = 1
                num -= 1
                break
            }
        }
    }
    return num == 0
}


canPlaceFlowers([1, 0], 1)
