function Thrust = GetThrust(DataStructure,CurrentTime)
%GetThrust(DataStructure,BurnTime)
%A function to find the thrust given the time, and data structure containg
%burn time as .burnTime and intial thrust as .initialThrust
%assuming constant thrust during burning
if CurrentTime <= DataStructure.burnTime 
    Thrust = DataStructure.initialThrust;
else
    Thrust = 0;
end
