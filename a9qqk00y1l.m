function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵A是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确或不存在');
        end
        % 使用左除运算符求解
        x = A \ b;
    elseif m > n
        % 超定系统（方程个数多于未知数），求最小二乘解
        x = A \ b;  % MATLAB会自动计算最小二乘解
    else
        % 欠定系统（方程个数少于未知数），求最小范数解
        x = A \ b;  % MATLAB会自动计算最小范数解
    end
end