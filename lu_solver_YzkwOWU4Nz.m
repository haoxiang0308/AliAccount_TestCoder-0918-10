function x = lu_solver(A, b)
% LU_SOLVER Solves the linear system Ax = b using LU decomposition
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   x - solution vector (n x 1)
%
% Example:
%   A = [4 2; 1 3];
%   b = [6; 7];
%   x = lu_solver(A, b);

    % Check if A is square
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    % Check if dimensions match
    if length(b) ~= n
        error('Dimensions of A and b do not match');
    end
    
    % Perform LU decomposition
    [L, U, P] = lu(A);
    
    % Check if matrix is singular by examining diagonal of U
    if any(abs(diag(U)) < eps)
        error('Matrix is singular, no unique solution exists');
    end
    
    % Solve the system using forward and backward substitution
    % P*A = L*U, so A = P^(-1)*L*U
    % We solve: L*y = P*b, then U*x = y
    
    % Forward substitution: solve L*y = P*b
    y = L \ (P * b);
    
    % Backward substitution: solve U*x = y
    x = U \ y;
end