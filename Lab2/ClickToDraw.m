% DrawOnClick - A Script to draw a shape where the user clicks
% Andres Reyes Garcia 02/12/2025

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

figure                       % Opens a new figure window
hold on
axis([-10 10 -10 10])        % Sets [x min, x max, y min, ymax] limits
[x,y] = ginput(1);           % Waits for the first click and then returns the coordinates where it happend

%% Declares the Arrow Shape
arrow = [0 1 1 3 3 1 1 0; 0 1 0.5 0.5 -0.5 -0.5 -1 0];
% declares colour depending on which side is clicked
if x < 0  % if clicked on the left side of the screen a red arrow will be drawn
    colour = 'r';
else % if clicked anywhere not on the left a black arrow will be drawn
    colour = 'k';
end
%Translates the arrow so that it's point is at the coordinates of the click
newArrow = translateShape(arrow,x,y);
%Plots the new arrow where the click occured
drawShape(newArrow,colour)