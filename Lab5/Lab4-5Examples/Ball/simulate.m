function newstate = simulate(state)
% Use Euler's Method to predict the velocity and height of the ball at next
% time step. The function will take the given data structure and update the
% values of velocity and height. Acceleration and timestep remain unchanged.
%
% INPUT:     state is a data structure containing:
%                  height (h), velocity (v), acceleration (a) timestep (dt) and current time (t).
% OUTPUT: same as 'state' but with height, velocity and time updated. 
    
% Make a new copy of all the current variables in state
newstate = state;
 
% 2.2.1 Use Euler's method to find the position at the next step
newstate.h = state.h + state.dt * state.v;
 
% 2.2.2 Use Euler's method to find the velocity at the next step
newstate.v = state.v + state.dt * state.a;
    
% 2.2.3 Increase the time by dt
newstate.t = state.t + state.dt;