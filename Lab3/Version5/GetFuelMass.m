function NewMass = GetFuelMass(DataStructure,time)    
%GetFuelMass(DataStructure,time) 
%Calculates the current mass of fuel given time and a data structure with
%initial fuel mass stored as .fuelMass and burn time stored as .burnTime
 
% 2.3. Calculate the current Mass of fuel
     
    %2.3.1 Calculate the Burn Rate
    BurnRate = DataStructure.fuelMass/DataStructure.burnTime; 
    %2.3.2 Calculate the New Mass of the fuel
    NewMass = max(DataStructure.fuelMass - BurnRate*time,0);
    %2.3.3 Ensure that fuel mass is not less than 0