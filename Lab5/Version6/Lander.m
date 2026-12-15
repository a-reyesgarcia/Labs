% A design for a simulated rocket landing. 
% Simulation uses Euler's Method to predict next steps. 
% Lander starts at 3000 metres high, and hopes to land gently by use of a controller.
% Andres Reyes Garcia 10/03/2026

% **** Main Script *****

% 0. Clear workspace etc for new run
clear variables
clc
close all

% 1. Initialise the values.
 
%    1.1 Set the Model Parameters.
state.fixedmass = 500;   %kg Rocket Mass with no fuel
state.fuelmass = 1500;   %kg
state.g = 9.81;          %ms^-2  Acceleration due to gravity
state.a = -state.g;      %ms^-2  Acceleration
state.v = -0;          %ms^-1  Velocity
state.h = 3000;          %m Height
state.t = 0;             %s Time
state.dt = 0.1;          %s Time Step Size
state.burnrate = 0.001;  %kgs^-1N^-1 
state.dragconstant = 1/3;%Ns^2m^-2
state.gain = 1000;       %kgs^-1
state.slope = -0.1;      %gradient for equation below
state.intercept = -1;     % ms^-1, value of velcocity at landing
state.targetvelocity = state.slope*state.h+state.intercept;%ms^-1 will be redefined every iteration
i = 0;                   % Counter to be used for the while loop         

%    1.2 Initialise vectors to store the data to plot.

%    1.2.1 Set the start and end value of t (0 to 400 seconds), and a step size (state. dt)
t = 0:state.dt:800;
A = zeros(1,length(t));    %ms^-2 Acceleration
V = zeros(1,length(t));    %ms^-1 Velocity
H = zeros(1,length(t));    %m Height
M = zeros(1,length(t));    %kg Mass
TV = zeros(1,length(t));   %ms^-2 Target Velocity
 
% 2. Repeat for each time step while the lander is above the ground.
while  state.h > 0
    % 2.4 Increase the counter
    i = i+1;

% 2.1 Store the data to plot later.
    A(1,i) = state.a;
    V(1,i) = state.v;
    H(1,i) = state.h;
    M(1,i) = state.fuelmass;
    TV(1,i)= state.targetvelocity;

    %2.1.1 recalculate the target velocity
    state.targetvelocity = state.slope*state.h+state.intercept;


% 2.2 Get the thrust from the controller.
    Thrust = ThrustControl(state);

% 2.3 Run the simulator to predict what will happen over the next time step.
    state = simulator(Thrust,state);


end 

%Ensures data is only plotted up to the point of landing
A = A(1:i); 
V = V(1:i);
H = H(1:i);
M = M(1:i);
t = t(1:i);
TV = TV(1:i);

% 3. Plot the data.
 PlotGraphs(A,V,H,M,t,TV)

% 4. Check for a successful Landing
[vLand,FuelLeft,maxAcc] = CheckCriteria(A,V,M);

