function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   x - solution vector (n x 1)
%
% Example:
%   A = [3, 2; 1, 4];
%   b = [7; 8];
%   x = solve_linear_system(A, b);

    % Check if inputs are valid
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    if length(b) ~= m
        error('Dimensions of A and b are incompatible');
    end
    
    % Check if matrix is singular
    if rcond(A) < eps
        warning('Matrix is close to singular, solution may be inaccurate');
    end
    
    % Solve the linear system
    x = A \ b;
end