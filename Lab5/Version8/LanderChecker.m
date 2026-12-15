%A Design to plot the final conditions for a simulated rocket launch as the
%target velocity at midpoint of height varies
% Andres Reyes Garcia 19/05/2026

% 0. Clear workspace etc for new run
clear variables
clc
close all

%Declare the initial state of the value for target velocity 
coeffs.target = -100; %This is the current value being of Target Velocity being Tested 
coeffs.max = -300; %Maximum magnitude of target velocity we will test
coeffs.min = -100; %Minimum magnitude of target velocity we will test
coeffs.step = -1;   %The interval at which we will test
coeffs.gain = 1000; %The gain at which we will test


%Declare vectors to store the results from the simultations
n = coeffs.min:coeffs.step:coeffs.max; %Declares the lenght of the vector that we will need as we will test from
VL = zeros(1,length(n)); %Velocity at Landing
MA = zeros(1,length(n)); %Maximum Acceleration
FL = zeros(1,length(n)); %Fuel Left
TV = zeros(1,length(n)); %Target Velocity
PWL = zeros(length(n),3001); %Values for the flight path as a PWL

%Run a loop between the maximum and Minimum
for i = 1:length(n)
    TV(i) = n(i);
    coeffs.target = n(i);
    [VL(i),MA(i),FL(i),PWL(i,:)] = Landerfunc(coeffs);
   
end

%Plot a graph of Vl,MA,and FL against TV
PlotGraphs(VL,MA,FL,TV,PWL)

