% This script plots a sine wave

% Define the x-axis values
x = linspace(0, 4*pi, 1000);

% Calculate the corresponding y-values (sine wave)
y = sin(x);

% Create the plot
plot(x, y);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave');

% Add a grid for better readability
grid on;