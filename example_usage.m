% 示例：使用solve_linear_system函数求解线性方程组
% 方程组示例：
% 2x + 3y = 7
% 4x - y = 1

% 定义系数矩阵A和常数向量b
A = [2, 3; 4, -1];
b = [7; 1];

% 调用函数求解
[x, status] = solve_linear_system(A, b);

% 显示结果
fprintf('线性方程组的解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));
if status == 1
    fprintf('求解状态: 成功\n');
else
    fprintf('求解状态: 失败\n');
end

% 验证解
fprintf('\n验证解的正确性:\n');
result = A * x;
fprintf('Ax = [%.4f; %.4f]\n', result(1), result(2));
fprintf('b  = [%.4f; %.4f]\n', b(1), b(2));