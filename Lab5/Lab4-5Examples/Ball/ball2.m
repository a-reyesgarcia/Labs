%% ball2.m  -  Using Euler's Method to Plot a Ball Thrown Upwards.
% The simulation will run until the ball hits the ground. 

%% Clear workspace
clear variables
clc
close all

%% 1. Initialise the values
% 1.1 Set the Model Parameters
state.a = -9.81;                % Acceleration m/s^2
state.dt = 0.01;                % The step size in seconds
state.v = 50;                    % The initial velocity m/s
state.h = 1e-9;                 % The initial height meters. Must be >0 to start.
state.t = 0;                       % Start time in seconds

% 1.2  Initialise vectors to store the data to plot
n = 600;                                     % The total number of iterations
V = nan(1,n);                           % Vector to store the values of v.
H = nan(1,n);                           % Vector to store the values of h.
T = nan(1,n);                           % Vector to store the values of t.
 
k = 0;                                    % the step counter

%% 2. Repeat for each time step while above the ground.
while (state.h>0  && k < n)
 
    % 2.1. Store the current values of both h and v for plotting later
    k = k + 1;
    V(k) = state.v;
    H(k) = state.h;
    T(k) = state.t;
 
    % 2.2.Run the simulator to predict what will happen over the next time step
    state =simulate(state); 
end    

%% 3. Plot the data
 
% Remove unused points
V = V(1:k);
H = H(1:k);
T = T(1:k);

PlotGraphs(V,H,T)