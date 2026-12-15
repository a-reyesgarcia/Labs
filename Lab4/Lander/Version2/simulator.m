function newstate = simulator(thrust,state)
%function newstate = simulator(thrust,state)
%A function to calculate the new state of the system using Euler's Method
%Andres Reyes Garcia 10/03/2026

%Copies the current state to the newstate to preserve any unchanged values
newstate = state;



%2.3.1 Calculate the acceleration.
newstate.a = GetAcceleration(thrust,state); 

%2.3.2 Use Euler's method to find the position at the next step.
newstate.h = state.h + state.dt * state.v;

%2.3.3 Use Euler's method to find the velocity at the next step.
newstate.v = state.v + state.dt * state.a;

 % 2.3.4 Use Euler's method to find the fuel mass at the next step
 newstate.fuelmass = state.fuelmass - state.burnrate * abs(thrust) * state.dt;

 %2.3.4.1 Boundaries are placed on the fuel mass
newstate.fuelmass = max(0,newstate.fuelmass);

%2.3.4 Increase the time by dt.
newstate.t = state.t + state.dt;