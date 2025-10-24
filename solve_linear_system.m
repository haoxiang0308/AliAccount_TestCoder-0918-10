function [x, status] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   status - 求解状态 (1表示成功，0表示失败)

    % 检查输入参数
    if nargin < 2
        error('需要提供系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵不是方阵，可能没有唯一解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < eps
        fprintf('警告: 矩阵接近奇异，解可能不准确\n');
        status = 0;
    else
        status = 1;
    end
    
    % 求解线性方程组
    try
        x = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        error(['求解过程中出错: ' ME.message]);
        x = [];
        status = 0;
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        fprintf('警告: 解的残差较大，residual = %e\n', residual);
    else
        fprintf('解的残差: %e\n', residual);
    end
end