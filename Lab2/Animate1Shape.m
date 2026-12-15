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

% Plots the consecutive shapes on the same figure
for i = 1:num
   
    %Caluclates the new shape
    currentShape = rotateAbout(currentShape,angle,AxisOfRotation(1,1),AxisOfRotation(1,2));

    %Plots the new shape
    drawShape(currentShape,'r');

    axis([-10 10 -10 10]); % sets x min, x max, y min, y max
    axis square % fixes the axis

     % Gives the frame number of the animation
    titleName = "frame number " + num2str(i);
    title(titleName)

    pause(0.1) % Waits 0.1 seconds to show the current plot
    
    
end

