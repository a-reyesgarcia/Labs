% Aim: Model a Saturn V rocket launch using Euler's Method
% % Andres Reyes Garcia 10/02/2026

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

% 1. Initialise the values

   % 1.1 Initialise any rocket constants needed for force formula	     
   %Model Parameters from Table in Lab 3 Notes Page 21
   Mdata.initialTotalMass = 2.9e6;  %kg
   Mdata.burnTime = 150;            %Seconds
   Mdata.initialThrust = 34e6;      %Newtons
   Mdata.g = 9.81;                  %Acceleration due to Gravity
   Mdata.fuelMass = 2150000;        %kg
   Mdata.currentFuelMass = 2150000; %kg
   Mdata.emptyMass = Mdata.initialTotalMass-Mdata.fuelMass; %kg
   Mdata.dragConstant = 0.6;        %Ns^2m^-2
   dt=0.1;

    % 1.2 Set the initial value of a, v and h (all zero)
        h = 0;
        v = 0;
        a = 0;

    % 1.3 Set the start and end value of t (0 to 300 seconds), and a step size (0.1)
        t = 0:dt:400;

    % 1.4 Define a vector of time steps called T
        T = nan(1,length(t));

    % 1.5  Initialise vectors of zeros to store calculated values (vectors called A,V,H)
        A = zeros(1,length(t));
        V = zeros(1,length(t));
        H = zeros(1,length(t));
        M = zeros(1,length(t));

% 2. Repeat for each time step:
    for i = 1:length(t)

    %2.1. Store the current values of a, v and h for plotting later.
        A(1,i) = a;
        V(1,i) = v;
        H(1,i) = h;

    %2.2. Calculate the current Thrust
        Thrust = GetThrust(Mdata,t(i));
       
    %2.3. Calculate the current Drag
        Drag = - Mdata.dragConstant * v * abs(v);

    %2.4. Calculate the current Mass of fuel
        Mdata.currentFuelMass = GetFuelMass(Mdata,t(i));
        M(1,i) = Mdata.currentFuelMass;

    %2.5. Calculate the acceleration.
        a = GetAcceleration(Thrust,Drag,Mdata);

    %2.6. Use Euler's method to find the height at the next step.
        h = h + dt * v; 
 
    %2.7. Use Euler's method to find the velocity at the next step.
        v = v + dt * a; 
    end
% 3. Plot the data.
    PlotGraphs(A,V,H,M,t)

    %% Questions
    %After 150s the acceleration is constant at -9.81 which is expected as
    %the mass is constant and there is no thrust
    %The mass decreases linearly between 0 and 150 seconds which is
    %expected
    
    %The velocity goes negative at 311.2 seconds which is also at the point
    %of the maximum height which is 2.086e5
    %At this time the acceleration is g downwards which makes sense as
    %there is no drag force acting only acceleration due to gravity.
    %5 seconds before there is an acceleration of 9.812 which is greater
    %than g which is due to the presence of a drag force whilst 5 seconds
    %after there is an acceleration of 9.808 which is smaller than g as the
    %drag force acts opposite to the acceleration due to gravity

    %When the rocket is ascending the drag force is downwards and so after
    %the fuel has run out the acceleration will be greater than g until the
    %rocket starts moving downwards at which point the acceleration will be
    %less than g as the drag acts upwards