function Acceleration = GetAcceleration(Thrust,Mass,g)
%GetAcceleration(Thrust,Mass,g)
%A function to find the acceleration given the thrust, mass, and
%acceleration due to gravity

% 2.2. Calculate the acceleration.
% 
%          2.1.1 Calculate the forces acting on the object. 
Force = Thrust - Mass*g;
%     	 2.1.2 Use Newton's second law (F = ma) to find the acceleration. 
Acceleration = Force/Mass;