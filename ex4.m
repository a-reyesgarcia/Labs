% Will plot a graph of y = 4x^3 - ax
% Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc
% Declare the values of x
x = -1:0.05:1;


% Loop through the values of a
for a = 0:5
    % Calculate the Value of y for each value of a

    y = 4*(x.^3)-a*(x);

    % Plot the graph of x against y on the same axes
    hold On
    plot(x,y)
end