function x = linear_solver(A, b)
% LINEAR_SOLVER 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2 1; 1 -3];
%   b = [5; 2];
%   x = linear_solver(A, b);

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，使用最小二乘法求解');
        x = A \ b;  % 使用最小二乘法
    else
        % 检查矩阵的条件数，判断是否为病态矩阵
        cond_A = cond(A);
        if cond_A > 1e12
            warning('矩阵A可能病态，解可能不准确');
        end
        
        % 求解线性方程组
        if det(A) == 0
            warning('矩阵A的行列式为0，方程组可能无解或有无穷多解');
            x = A \ b;  % 即使奇异也尝试求解
        else
            x = A \ b;  % 使用MATLAB内置的求解器
        end
    end
end