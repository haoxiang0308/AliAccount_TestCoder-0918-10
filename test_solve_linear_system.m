% 测试求解线性方程组的函数
clear;
clc;

% 测试案例1：2x2方程组
fprintf('测试案例1：2x2方程组\n');
A1 = [2, 1; 1, -3];
b1 = [5; 1];
x1 = solve_linear_system(A1, b1);
fprintf('方程组：\n');
fprintf('2x1 + x2 = 5\n');
fprintf('x1 - 3x2 = 1\n');
fprintf('解：x1 = %.4f, x2 = %.4f\n', x1(1), x1(2));
fprintf('验证：A*x = [%.4f; %.4f], b = [%.4f; %.4f]\n\n', A1*x1, b1);

% 测试案例2：3x3方程组
fprintf('测试案例2：3x3方程组\n');
A2 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b2 = [1; -2; 0];
x2 = solve_linear_system(A2, b2);
fprintf('解：x1 = %.4f, x2 = %.4f, x3 = %.4f\n', x2(1), x2(2), x2(3));
fprintf('验证：A*x = [%.4f; %.4f; %.4f], b = [%.4f; %.4f; %.4f]\n\n', A2*x2, b2);

% 测试案例3：奇异矩阵
fprintf('测试案例3：奇异矩阵\n');
A3 = [1, 2; 2, 4];  % 行列式为0的矩阵
b3 = [3; 6];
x3 = solve_linear_system(A3, b3);
fprintf('解：x1 = %.4f, x2 = %.4f\n', x3(1), x3(2));
fprintf('验证：A*x = [%.4f; %.4f], b = [%.4f; %.4f]\n\n', A3*x3, b3);

% 测试案例4：非方阵（超定系统）
fprintf('测试案例4：非方阵（超定系统）\n');
A4 = [1, 1; 1, 2; 1, 3];  % 3x2矩阵
b4 = [1; 3; 5];
x4 = solve_linear_system(A4, b4);
fprintf('解：x1 = %.4f, x2 = %.4f\n', x4(1), x4(2));
fprintf('验证：A*x = [%.4f; %.4f; %.4f], b = [%.4f; %.4f; %.4f]\n', A4*x4, b4);