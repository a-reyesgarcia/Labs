% A script to wait for 4 clicks and then plot stars at each point with a
% different number of sides
% Andres Reyes Garcia 02/12/2025

%% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

%% Finds the coordinates of the first n clicks
n=4;
figure                       % Opens a new figure window
hold on
axis([-10 10 -10 10])        % Sets [x min, x max, y min, ymax] limits
[x,y] = ginput(n);           % Waits for the four click and then returns the coordinates where they happend

%% Defines the stars and plots them
for i = 1:n
    star = DefineStar(i+3); %Defines the coordinates of the star for a star of i +3 points
    star = translateShape(star,x(i),y(i)); % Translates the star to where the click occured
    drawShape(star,'r') %Draws the star where the click occured
end

