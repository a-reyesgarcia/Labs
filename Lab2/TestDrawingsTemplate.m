% A script to test different drawing functions
% Andres Reyes Garcia 02/12/2025

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

%% Exercise 1: Get some shapes defined
% (a) define an arrow shape
arrow = [0 1 1 3 3 1 1 0; 0 1 0.5 0.5 -0.5 -0.5 -1 0];
% (b) and (c) translate the arrow to (2,3)
translatedArrow = translateShape(arrow,2,3);

% (d) and (e) Rotate the arrow by pi/4est the rotation
rotatedArrow = rotateShape(translatedArrow,pi/4);

%% Exercise 2: Check it worked by plotting
% Open a figure, make sure we change the setting to Hold on
figure
hold on
% Draw the original arrow in red
drawShape(arrow,'r');

% Draw the translated arrow in green
drawShape(translatedArrow,'g');

% Draw the rotated arrow in black
drawShape(rotatedArrow,'k');

%% Exercise 3: Test Reflections

% Reflect the arrow in y and plot it
reflectedy = reflectShape(translatedArrow,'y');
drawShape(reflectedy,'c');
% Reflect the arrow in x and add to plot
reflectedx = reflectShape(reflectedy,'x');
drawShape(reflectedx,'m');

axis([-10 10 -10 10]);
axis square



