% MATLAB script to plot a sine wave
% Generated with random filename

% Define x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate y values as sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave Plot');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0 4*pi]);

% Add a horizontal line at y=0 for reference
hold on;
plot([0 4*pi], [0 0], 'k--', 'LineWidth', 0.5);
hold off;

% Display the plot
disp('Sine wave plot created successfully!');