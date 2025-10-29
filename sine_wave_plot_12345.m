% MATLAB script to plot a sine wave
% Clear workspace and close all figures
clear all;
close all;
clc;

% Define x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate y values as sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add title and labels
title('Sine Wave Plot');
xlabel('x (radians)');
ylabel('sin(x)');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0 4*pi]);

% Add horizontal line at y=0 for reference
hold on;
plot([0 4*pi], [0 0], 'k--', 'LineWidth', 0.5);
hold off;

% Display the plot
disp('Sine wave plot created successfully!');