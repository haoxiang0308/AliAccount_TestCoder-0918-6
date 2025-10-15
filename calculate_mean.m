function result = calculate_mean(data)
% This function calculates the mean value of the input data
% Input: data - array or matrix of numbers
% Output: result - mean value

    if isempty(data)
        result = NaN; % Return NaN for empty input
    else
        result = sum(data(:)) / numel(data); % Calculate mean
    end
end