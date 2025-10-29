function result = calculate_mean(data)
% This function calculates the mean of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end