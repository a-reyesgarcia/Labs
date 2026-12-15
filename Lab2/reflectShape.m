function newShape = reflectShape(shape,axis)
%reflects a shape in the the axis chosen by the user
%Takes a shape stored as a matrix and calls the appropriate reflection
%function defined earlier. 
%Only works for axis x and y (case insensitive) and else responds with a
%warning
% Andres Reyes Garcia 02/12/2025
if strcmpi('x',axis)
    newShape = reflectx(shape);
elseif strcmpi('y',axis)
    newShape = reflecty(shape);
else
    newShape = shape;
    warning('Invalid Axis')
end
end