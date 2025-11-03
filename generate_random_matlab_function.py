import random
import string

def generate_random_matlab_function():
    # Generate a random filename for the MATLAB function
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"mean_func_{random_string}.m"
    
    # Define the MATLAB function content
    matlab_function = '''function result = mean_calc(data)
% MEAN_CALC calculates the mean of the input data
% Input: data - array of numbers
% Output: result - mean value of the input data

    if isempty(data)
        result = NaN; % Return NaN for empty input
    else
        result = sum(data(:)) / numel(data); % Calculate mean
    end
end'''
    
    # Write the function to the randomly named file
    with open(filename, 'w') as f:
        f.write(matlab_function)
    
    print(f"MATLAB function saved to file: {filename}")
    return filename

# Generate the random MATLAB function file
random_filename = generate_random_matlab_function()