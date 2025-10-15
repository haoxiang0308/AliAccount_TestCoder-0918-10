% This MATLAB script plots a sine wave.
%
% It generates a vector of x values from 0 to 2*pi, computes the sine of
% those values, and plots the result with labels and a title.

% Define the range of x values
x = linspace(0, 2*pi, 1000);

% Calculate the corresponding y values (sine of x)
y = sin(x);

% Create the plot
figure;
plot(x, y);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Plot of a Sine Wave');

% Optional: Add a grid for better readability
grid on;