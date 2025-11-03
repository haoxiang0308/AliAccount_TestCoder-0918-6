function [x, flag] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   flag - 求解状态标志 (1=成功, 0=奇异矩阵, -1=维度不匹配)

    % 检查输入维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为奇异矩阵
    if rcond(A) < eps
        warning('矩阵接近奇异，可能无唯一解');
        x = [];
        flag = 0;
        return;
    end
    
    % 使用左除运算符求解线性方程组
    x = A \ b;
    flag = 1;
end

% 示例用法
% A = [2, 1, -1; -3, -1, 2; -2, 1, 2];
% b = [8; -11; -3];
% [x, flag] = solve_linear_system(A, b);
% if flag == 1
%     fprintf('解为: x = [%f, %f, %f]\n', x);
% else
%     fprintf('求解失败\n');
% end