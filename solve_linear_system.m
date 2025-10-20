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
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵A不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的秩以确定解的存在性
    rankA = rank(A);
    augmented_matrix = [A, b];
    rankAug = rank(augmented_matrix);
    
    if rankA ~= rankAug
        warning('方程组无解（系数矩阵与增广矩阵的秩不相等）');
        solution = [];
        return;
    elseif rankA < n
        warning('方程组有无穷多解（系数矩阵的秩小于未知数个数）');
        % 使用最小二乘解作为返回值
        solution = A \ b;
    else
        % 唯一解的情况
        solution = A \ b;
    end
    
    % 验证解的正确性（可选）
    if ~isempty(solution)
        residual = norm(A * solution - b);
        if residual > 1e-10
            warning('解的精度可能较低，残差为: %f', residual);
        end
    end
end