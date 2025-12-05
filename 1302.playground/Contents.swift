public class TreeNode {
    public var val: Int
    public var left: TreeNode?
    public var right: TreeNode?
    public init() { self.val = 0; self.left = nil; self.right = nil; }
    public init(_ val: Int) { self.val = val; self.left = nil; self.right = nil; }
    public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
        self.val = val
        self.left = left
        self.right = right
    }
}

func deepestLeavesSum(_ root: TreeNode?) -> Int {
    var arr = [Int]()
    var maxDepth = 0
    lookDeep(root, 0, &maxDepth, &arr)
    return arr.reduce(0, +)
}

func lookDeep(_ root: TreeNode?, _ depth: Int, _ maxDepth: inout Int, _ arr: inout [Int]) {

    if root == nil {
        return
    }
    if depth > maxDepth {
        arr.removeAll()
        arr.append(root!.val)
    } else if depth == maxDepth {
        arr.append(root!.val)
    }
    maxDepth = max(maxDepth, depth)

    lookDeep(root?.left, depth + 1, &maxDepth, &arr)
    lookDeep(root?.right, depth + 1, &maxDepth, &arr)
}
