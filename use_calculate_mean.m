% Script to use the calculate_mean function and save result to a file with random name

% Example data
data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

% Calculate mean using our function
mean_value = calculate_mean(data);

% Generate a random filename
random_name = ['result_' num2str(randi(9999)) '.mat'];

% Save the mean value to the file
save(random_name, 'mean_value');

fprintf('Mean value %.4f saved to file: %s\n', mean_value, random_name);