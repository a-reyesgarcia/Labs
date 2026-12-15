% Plots ex4 and ex5 on the same figure 
% Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc
% Calls a new figure
figure
% Defines as 2 vertical Tiles
tiledlayout(2,1)

% Declares the first Tile
nexttile

% Executes the script from excercise 4
ex4
grid on
title('Excercise 4')

% Declares the second Tile
nexttile

% Executes the script from excercise 5
ex5
grid on
title(['Exercise 5'])

