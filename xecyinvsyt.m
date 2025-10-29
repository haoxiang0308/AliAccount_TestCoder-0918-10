function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if det(A) == 0
            warning('系数矩阵是奇异的，可能无解或有无穷多解');
            % 使用伪逆求解
            x = pinv(A) * b;
        else
            % 使用左除求解
            x = A \ b;
        end
    else
        % 对于非方阵，使用最小二乘解
        x = A \ b;
    end
end

% 示例用法
function demo()
    % 示例1: 3x3方程组
    fprintf('示例1: 3x3方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解为: x1 = %.2f, x2 = %.2f, x3 = %.2f\n', x1(1), x1(2), x1(3));
    
    % 验证解
    fprintf('验证: A*x = [%.2f; %.2f; %.2f], b = [%.2f; %.2f; %.2f]\n', ...
        A1*x1(1:3,1), b1(1), b1(2), b1(3));
    
    % 示例2: 奇异矩阵
    fprintf('\n示例2: 奇异矩阵\n');
    A2 = [1, 2; 2, 4];  % 行列式为0
    b2 = [3; 6];
    
    x2 = solve_linear_system(A2, b2);
    fprintf('奇异矩阵的解: x1 = %.2f, x2 = %.2f\n', x2(1), x2(2));
    
    % 示例3: 超定方程组（最小二乘解）
    fprintf('\n示例3: 超定方程组（最小二乘解）\n');
    A3 = [1, 1; 2, 1; 3, 1];  % 3x2矩阵
    b3 = [2; 3; 4];
    
    x3 = solve_linear_system(A3, b3);
    fprintf('最小二乘解: x1 = %.2f, x2 = %.2f\n', x3(1), x3(2));
end