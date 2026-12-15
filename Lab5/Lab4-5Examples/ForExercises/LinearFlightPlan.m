% A script to plot a simple linear flight plan

% Constants needed for line y=m*x+c
slope = -0.1;        % <--- *TODO* CHANGE TO YOUR VALUE
intercept = 0;    % <--- *TODO* CHANGE TO YOUR VALUE

% Define x coordinates (heights (m))
x = 0:1:3000;

% Define y coordinates (velocities (m/s))
y = slope*x + intercept;

% Plot the flight plan
plot(x,y);
xlabel('Height (m)')
ylabel('Target velocity (m/s)')
grid 

% Add two points to show fixed points where line should pass through
hold on
initialV = -300; % m/s
landingV = 0;    % m/s
initialH = 3000; % m
landingH = 0;    % m
plot(landingH,landingV,'ro') % ending coordinates
plot(initialH,initialV,'bo') % starting co-ordinates
title({'Linear Flight Plan'})
text(0,-300,{'If the slope and intercept are correct';'The line should pass through the two dots'})

% Move the x axis
set(gca, 'XAxisLocation', 'top')