function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < eps
            warning('系数矩阵接近奇异，解可能不准确或不存在');
        end
    end
    
    % 求解线性方程组
    try
        solution = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        error(['求解过程中发生错误: ', ME.message]);
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    if norm(residual) > 1e-10
        warning('解的精度可能较低，残差范数为: %e', norm(residual));
    end
end