function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
% 输出:
%   x - 解向量
%   info - 求解信息结构体
%     info.success - 求解是否成功
%     info.method - 使用的求解方法
%     info.condition_number - 矩阵条件数

    % 初始化信息结构体
    info.success = false;
    info.method = '';
    info.condition_number = cond(A);
    
    % 检查输入维度是否匹配
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= n
        error('常数向量b的长度必须与矩阵A的行数相同');
    end
    
    % 检查矩阵是否奇异或接近奇异
    if rcond(A) < eps
        warning('矩阵接近奇异，解可能不准确');
    end
    
    % 尝试不同的求解方法
    try
        % 首先尝试直接求解 A\b (MATLAB推荐的求解方法)
        x = A \ b;
        info.success = true;
        info.method = 'Backslash operator (LU decomposition)';
        
        % 验证解的正确性
        residual = norm(A * x - b);
        if residual > 1e-10
            warning(['解的残差较大: ' num2str(residual)]);
        end
    catch ME
        % 如果直接求解失败，尝试伪逆方法
        if strcmp(ME.identifier, 'MATLAB:matrix:singularMatrix')
            x = pinv(A) * b;  % 使用伪逆
            info.success = true;
            info.method = 'Pseudoinverse (pinv)';
            warning('使用伪逆方法求解奇异或病态矩阵');
        else
            rethrow(ME);
        end
    end
    
    % 如果需要，还可以提供其他求解方法的选项
    % 例如：LU分解、QR分解等
end

% 示例用法
function example_usage()
    % 示例1: 普通线性方程组
    fprintf('示例1: 普通线性方程组\n');
    A1 = [2, 1, 1; 1, 3, 2; 1, 0, 0];
    b1 = [4; 5; 1];
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('解: x = [%.4f, %.4f, %.4f]\n', x1);
    fprintf('方法: %s\n\n', info1.method);
    
    % 示例2: 病态矩阵
    fprintf('示例2: 病态矩阵\n');
    A2 = [1, 2, 3; 4, 5, 6; 7, 8, 9];  % 奇异矩阵
    b2 = [1; 2; 3];
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('解: x = [%.4f, %.4f, %.4f]\n', x2);
    fprintf('方法: %s\n\n', info2.method);
    
    % 示例3: 正定矩阵
    fprintf('示例3: 正定矩阵\n');
    A3 = [4, -1, 0; -1, 4, -1; 0, -1, 4];
    b3 = [3; 2; 3];
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('解: x = [%.4f, %.4f, %.4f]\n', x3);
    fprintf('方法: %s\n', info3.method);
end