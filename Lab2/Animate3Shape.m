% A script to test rotating several arrows
% Andres Reyes Garcia 02/12/2025

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

%% Declares the arrow shape
arrow =  [0 1 1 3 3 1 1 0; 0 1 0.5 0.5 -0.5 -0.5 -1 0];
currentShapeRevolution = arrow; % Declares for the arrow spinning
currentShapeTranslation = arrow; % Declares fof the arrow moving upwards

%Declares the number of frames that the arrow will take to rotate
num = 40;

% Declares how high the arrow will travel over the course of one revolution
height = 4;

% Declares how high the arrow will travel each frame
increment = height/num;

% Declares the frames per second
fps = 20;
timePerFrame = 1/fps; 

%% Calculates the angle of rotation
angle = 2*pi *(1/num);

%Declares the axis of rotation
AxisOfRotation = [1.5,-4];

%% Opens a new figure
figure

%% Plots the consecutive shapes on the same figure
for i = 1:num
   hold on
   
    %Caluclates the new shape (rotation)
    currentShapeRevolution = rotateAbout(currentShapeRevolution,angle,AxisOfRotation(1,1),AxisOfRotation(1,2));

    %Plots the new shape (Rotation)
    drawShape(currentShapeRevolution,'r');

    %Calculates the new shape (translation)
    currentShapeTranslation = translateShape(currentShapeTranslation,0,increment);

    %Plots the new shape (Translation)
    drawShape(currentShapeTranslation,'c')

   

    axis([-10 10 -10 10]); % sets x min, x max, y min, y max
    axis square % fixes the axis

    ClickLoc = get(gca,'CurrentPoint');
    ClickLoc = ClickLoc(1,1:2);
    plot(ClickLoc(1),ClickLoc(2),'o')


     % Gives the frame number of the animation
    titleName = "frame number " + num2str(i);
    title(titleName)

    pause(timePerFrame) % cycles through at the predcided frame rate
    clf
    
end

hold off