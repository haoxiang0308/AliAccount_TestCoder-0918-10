% MATLAB script to plot a sine wave
% Clear workspace and close all figures
clear all;
close all;
clc;

% Define the x-axis range
x = 0:0.01:2*pi;

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Add some styling
xlim([0, 2*pi]);