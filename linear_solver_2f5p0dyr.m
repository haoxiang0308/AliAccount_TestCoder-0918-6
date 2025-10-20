function [x, flag] = linear_solver_2f5p0dyr(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   flag - 求解状态 (1=成功求解, 0=矩阵奇异无法求解, -1=维度不匹配)

    % 检查输入维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵维度是否匹配
    if size(A, 1) ~= size(A, 2)
        fprintf('警告: 系数矩阵不是方阵，尝试使用最小二乘解\n');
        x = A \ b;
        flag = 1;
        return;
    end
    
    % 检查矩阵是否奇异
    detA = det(A);
    if abs(detA) < 1e-10
        fprintf('矩阵接近奇异，可能无唯一解\n');
        % 尝试使用伪逆求解
        x = pinv(A) * b;
        if norm(A*x - b) < 1e-8
            flag = 1;
        else
            flag = 0;
        end
        return;
    end
    
    % 使用高斯消元法求解
    try
        x = A \ b;
        flag = 1;
    catch
        % 如果直接求解失败，尝试其他方法
        x = inv(A) * b;
        flag = 1;
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-8
        fprintf('警告: 解的残差较大，residual = %e\n', residual);
    end
end

% 示例用法
function example_usage()
    % 示例1: 普通线性方程组
    fprintf('=== 示例 1: 普通线性方程组 ===\n');
    A1 = [2, 1, 1; 1, 3, 2; 1, 0, 0];
    b1 = [4; 5; 1];
    [x1, flag1] = linear_solver_2f5p0dyr(A1, b1);
    fprintf('方程组:\n');
    fprintf('2x1 + x2 + x3 = 4\n');
    fprintf('x1 + 3x2 + 2x3 = 5\n');
    fprintf('x1 = 1\n');
    fprintf('解: x = [%f, %f, %f], flag = %d\n', x1(1), x1(2), x1(3), flag1);
    
    % 示例2: 奇异矩阵
    fprintf('\n=== 示例 2: 奇异矩阵 ===\n');
    A2 = [1, 2; 2, 4];
    b2 = [3; 6];
    [x2, flag2] = linear_solver_2f5p0dyr(A2, b2);
    fprintf('解: x = [%f, %f], flag = %d\n', x2(1), x2(2), flag2);
    
    % 示例3: 3x3系统
    fprintf('\n=== 示例 3: 3x3 线性方程组 ===\n');
    A3 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
    b3 = [1; -2; 0];
    [x3, flag3] = linear_solver_2f5p0dyr(A3, b3);
    fprintf('解: x = [%f, %f, %f], flag = %d\n', x3(1), x3(2), x3(3), flag3);
end