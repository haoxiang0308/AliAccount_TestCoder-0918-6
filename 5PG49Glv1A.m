function result = solve_linear_equations(matrix_A, vector_b)
% SOLVE_LINEAR_EQUATIONS Solves linear equations of the form Ax = b
% Inputs:
%   matrix_A - coefficient matrix
%   vector_b - constant vector
% Output:
%   result - solution vector
%
% This function solves a system of linear equations using MATLAB's
% built-in backslash operator, which automatically selects the best
% algorithm based on the properties of the coefficient matrix.

    % Validate inputs
    if ~ismatrix(matrix_A) || ~isvector(vector_b)
        error('Inputs must be a matrix and a vector');
    end
    
    [rows_A, cols_A] = size(matrix_A);
    if rows_A ~= length(vector_b)
        error('Number of rows in A must match length of b');
    end
    
    % Check for square matrix if solving square system
    if cols_A == rows_A
        % Check condition number to warn about potential numerical issues
        cond_num = cond(matrix_A);
        if cond_num > 1e12
            warning('Matrix is ill-conditioned, results may be inaccurate');
        end
    end
    
    % Solve the linear system using the backslash operator
    result = matrix_A \ vector_b;
end