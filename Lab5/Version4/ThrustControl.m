function Thrust = ThrustControl(state)
%function Thrust = ThrustControl(state)
%A function to define thrust depending on the gain (.gain), target velocity
%(.targetvelocity), current velocity (.v), mass (.fixedmass and .fuelmass),
%and acceleration due to gravity (.g)
%Andres Reyes Garcia 10/03/2026

% 1. Calculate the thrust
% 1.1 Use the equation gain*(Target velocity - current velocity) + weight =Thrust
Thrust = state.gain*(state.targetvelocity-state.v) + (state.fixedmass+state.fuelmass)*state.g;

