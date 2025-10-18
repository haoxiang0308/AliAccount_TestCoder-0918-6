function result = calculate_mean(input_array)
    % Вычисляет среднее значение массива
    if isempty(input_array)
        result = NaN; % Возвращаем NaN, если массив пуст
    else
        result = sum(input_array(:)) / numel(input_array);
    end
end
