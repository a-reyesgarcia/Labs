% Aim: Model a Saturn V rocket launch using Euler's Method
% % % Andres Reyes Garcia 10/02/2026

% Clear the workspace and command window
clear variables
clc
close all; % close any open figures

% 1. Initialise the values
    % 1.1 Initialise any rocket constants needed for force formula	     
    dt=0.1;
    g = 9.81;               %ms^-2
    InitialMass = 2900000;  %kg
    TotalThrust = 34000000; %N
    BurnTime1 = 150;        %Seconds
    FuelMass1 = 2150000;    %kg

    % 1.2 Set the initial value of a, v and h (all zero)
        h = 0;
        v = 0;
        a = 0;

    % 1.3 Set the start and end value of t (0 to 300 seconds), and a step size (0.1)
        t = 0:dt:300;

    % 1.4 Define a vector of time steps called T
        T = nan(1,length(t));

    % 1.5  Initialise vectors of zeros to store calculated values (vectors called A,V,H)
        A = zeros(1,length(t));
        V = zeros(1,length(t));
        H = zeros(1,length(t));

% 2. Repeat for each time step:
    for i = 1:length(t)

    %2.1. Store the current values of a, v and h for plotting later.
    A(1,i) = a;
    V(1,i) = v;
    H(1,i) = h;

    %2.2. Calculate the current Thrust
        Thrust = GetThrust(TotalThrust,t(i),BurnTime1);

    %2.3. Calculate the acceleration.
        a = GetAcceleration(Thrust,InitialMass,g);

    %2.4. Use Euler's method to find the height at the next step.
        h = h + dt * v; 
 
    %2.5. Use Euler's method to find the velocity at the next step.
        v = v + dt * a; 
    end
% 3. Plot the data.
    PlotGraphs(A,V,H,t)



%% Questions
%Acceleration before 150 should be 1.91 and after -9.81
%The shapes look reasonable for the values however they are physically
%unrealistic as there is negative height