% MATLAB script to plot a sine wave
% Clear workspace and close all figures
clear all;
close all;
clc;

% Define x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate y values as sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Add a second plot with cosine for comparison
hold on;
z = cos(x);
plot(x, z, 'r--', 'LineWidth', 2);
legend('sin(x)', 'cos(x)', 'Location', 'best');
hold off;