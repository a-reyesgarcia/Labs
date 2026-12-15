% A script to test rotating several arrows
% Andres Reyes Garcia 02/12/2025

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

%Declares the arrow shape
arrow =  [0 1 1 3 3 1 1 0; 0 1 0.5 0.5 -0.5 -0.5 -1 0];
currentShape = arrow;

% asks the user for the number of arrows
num = input('how many arrows?');

%Calculates the angle of rotation
angle = 2*pi *(1/num);

%Declares the axis of rotation
AxisOfRotation = [1.5,-4];

%Opens a new figure
figure
hold on
% Plots each arrow one at time on the same figure
for i = 1:num
    %sets the shape to the next rotation
    currentShape = rotateAbout(currentShape,angle,AxisOfRotation(1,1),AxisOfRotation(1,2));
    
    %Plots the new shape
    drawShape(currentShape,'r');
end

