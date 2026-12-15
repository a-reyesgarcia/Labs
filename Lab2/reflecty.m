function newShape = reflecty(shape)
%reflects a shape in the y axis
%Takes a shape stored as a matrix and uses the reflection matrix to create
%a new matrix of the same dimensions
% Andres Reyes Garcia 02/12/2025
newShape = [-1 0; 0 1]*shape;
end