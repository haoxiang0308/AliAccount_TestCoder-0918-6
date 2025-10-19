function avg = calculateMean(arr)
    % Вычисляет среднее значение массива
    if isempty(arr)
        avg = 0;
    else
        avg = sum(arr) / length(arr);
    end
end