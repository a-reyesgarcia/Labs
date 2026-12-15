%Plot data from the file TestData and identify the maximum load
%Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc

% Load the file
load TestData.csv


% Load the displacement from the data into the value displacement
displacement = TestData(:,1);

% Load the force from the data into the value force
force = TestData(:,2);

% Plots a graph of load against displacement
plot(displacement,force)
% Labels the y axis
ylabel('Applied Load (kN)')
% Labels the x axis
xlabel('Displacement (mm)')
% Titles the Graph
title('Graph of load against displacement')
% Adds a grid
grid on

% Finds the maximum load with M being the maximum value and Index is the
% value
[M,Index] = max(force);

% Find the corresponding extention to the maximum load
Mx = displacement(Index);

hold on
% Label the maximum point on the same graph
text(Mx,M,'  maximum load')

% Place a red cross at the maximum point
plot(Mx,M,'rx')

hold off