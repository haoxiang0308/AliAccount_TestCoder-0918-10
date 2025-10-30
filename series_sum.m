% MATLAB script to calculate the sum of a series
% The series: Sum of squares from 1 to n

n = 10;  % Define the number of terms
sum_series = 0;  % Initialize the sum

% Loop to calculate the sum of squares
for i = 1:n
    sum_series = sum_series + i^2;
end

% Display the result
fprintf('The sum of squares from 1 to %d is %d\n', n, sum_series);

% Save the result to a variable
result = sum_series;