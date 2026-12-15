function Thrust = GetThrust(InitialThrust,CurrentTime,BurnTime)
%GetThrust(InitialThrust,CurrentTime,BurnTime)
%A function to find the thrust given the time, burn time, and intial thrust
%assuming constant thrust during burning
if CurrentTime <= BurnTime 
    Thrust = InitialThrust;
else
    Thrust = 0;
end
