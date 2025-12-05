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

func insertIntoBST(_ root: TreeNode?, _ val: Int) -> TreeNode? {
    return dfs(root, val)
}

func dfs(_ root: TreeNode?, _ val: Int) -> TreeNode? {
    guard let node = root else {
        return TreeNode(val)
    }
    if val < node.val {
        node.left = dfs(node.left, val)
    } else {
        node.right = dfs(node.right, val)
    }
    return node
}

let node1 = TreeNode(1)
let node3 = TreeNode(3)
let node2 = TreeNode(2, node1, node3)
let node7 = TreeNode(7)
let root = TreeNode(4, node2, node7)

insertIntoBST(root, 5)
