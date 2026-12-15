function Acceleration = GetAcceleration(Thrust,DataStructure)
%GetAcceleration(Thrust,DataStructure)
%A function to find the acceleration given the thrust, and a data structure
%where acceleration due to gravity is stored as .g and the mass of the
%object is stored as .initialTotalMass
% 2.2. Calculate the acceleration.
% 
%          2.1.1 Calculate the forces acting on the object. 
Force = Thrust - DataStructure.initialTotalMass*DataStructure.g;
%     	 2.1.2 Use Newton's second law (F = ma) to find the acceleration. 
Acceleration = Force/DataStructure.initialTotalMass;