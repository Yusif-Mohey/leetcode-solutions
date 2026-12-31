class Solution(object):
    def findCenter(self, edges):
        """
        :type edges: List[List[int]]
        :rtype: int
        """
        # print(edges)
        return edges[0][0] if edges[0][0] in edges[1] else edges[0][1]

print(Solution.findCenter(Solution(), [[1, 2], [2, 3], [4, 2]])) # 2
print(Solution.findCenter(Solution(), [[1,2], [5,1], [1,3], [1,4]])) # 1


