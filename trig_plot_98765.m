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

% Add some styling
xlim([0 4*pi]);
ylim([-1.1 1.1]);

% Display the plot
hold on;
% Mark the π intervals on x-axis
x_ticks = 0:pi/2:4*pi;
x_labels = arrayfun(@(x) sprintf('%.1fπ', x/pi), x_ticks, 'UniformOutput', false);
set(gca, 'XTick', x_ticks, 'XTickLabel', x_labels);

% Add legend
legend('sin(x)', 'Location', 'best');