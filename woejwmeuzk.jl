# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来进行转置 (Julia中的便捷语法)
transposed_matrix2 = matrix'

println("\n使用 ' 语法转置后的矩阵:")
println(transposed_matrix2)