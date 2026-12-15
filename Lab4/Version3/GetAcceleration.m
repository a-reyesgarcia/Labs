function Acceleration = GetAcceleration(Thrust,DataStructure)
%GetAcceleration(Thrust,DataStructure)
%A function to find the acceleration given the thrust, and a data structure
%where acceleration due to gravity is stored as .g and the fuel mass of the
%object is stored as .fuelmass, the empty mass is stored as .fixedmass and
%the drag constant is stored as .dragconstant
% Andres Reyes Garcia 10/03/2026

% 2.2. Calculate the acceleration.

%2.3.1.2 Calculate the drag
Drag = -DataStructure.dragconstant * DataStructure.v * abs(DataStructure.v);

%          2.1.1 Calculate the forces acting on the object. 
Force = Thrust + Drag - (DataStructure.fuelmass+DataStructure.fixedmass)*DataStructure.g;

%     	 2.1.2 Use Newton's second law (F = ma) to find the acceleration. 
Acceleration = Force/(DataStructure.fuelmass+DataStructure.fixedmass);