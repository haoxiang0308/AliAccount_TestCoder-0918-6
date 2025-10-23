# Julia程序：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 也可以使用 ' 作为转置操作符
transposed_matrix2 = matrix'

println("\n使用 ' 操作符转置的矩阵:")
display(transposed_matrix2)

# 创建一个非方阵来展示转置效果
rect_matrix = [1 2 3 4;
               5 6 7 8]

println("\n原始矩形矩阵:")
display(rect_matrix)

println("\n矩形矩阵的转置:")
display(transpose(rect_matrix))