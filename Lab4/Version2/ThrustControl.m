function Thrust = ThrustControl(state)
%function Thrust = ThrustControl(state)
%A function to define thrust depending on the mass of fuel left which is
%stored in the datastructure in the form .fuelmass
%Andres Reyes Garcia 10/03/2026

%2.2 Check that there is fuel left to be burnt
if state.fuelmass > 0
    Thrust = 50000;
else
    Thrust = 0;
end