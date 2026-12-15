% Fitting a cubic equation through 4 data points
% Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc

% Declare the x values
x = [-1 0 1 2];

% Declare the y values
y = [4 2 0 4];

% Find the coefficients of the cubic that passes throught the points with a polyfit
p = polyfit(x,y,3);

% Find the equation of the cubic from the polyfit
x1 = linspace(-3,3);
y1 = polyval(p,x1);

% Plot the equation on a graph as a solid green line
hold on
plot(x1,y1,'g-')

% Plot the original values on the same graph as red crosses
plot(x,y,'rx')
hold off