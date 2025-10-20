# 创建一个3x3的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 对矩阵进行转置操作
A_transpose = transpose(A)

println("转置后的矩阵 A^T:")
display(A_transpose)

# 使用另一种转置方法
A_transpose2 = A'

println("使用 ' 运算符转置后的矩阵 A^T:")
display(A_transpose2)

# 创建一个非方阵进行测试
B = [1 2 3 4; 5 6 7 8]

println("原始矩阵 B (2x4):")
display(B)

B_transpose = B'

println("转置后的矩阵 B^T (4x2):")
display(B_transpose)