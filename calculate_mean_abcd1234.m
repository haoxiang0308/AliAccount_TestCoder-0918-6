function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        error('Input data is empty');
    end
    
    result = sum(data(:)) / numel(data);
end