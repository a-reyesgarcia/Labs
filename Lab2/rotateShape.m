function newShape = rotateShape(shape,angle)
%rotates a shape by an angle a
%the shape is given as a matrix and the angle is given in radians
%the shape is output as a matrix
% Andres Reyes Garcia 02/12/2025
newShape = [cos(angle) -sin(angle); sin(angle) cos(angle)]*shape;
end