function newShape = rotateAbout(shape,angle,x,y)
%rotates shape by an angle a about a point x,y
%the angle is given in radians
% Andres Reyes Garcia 02/12/2025
newShape = shape;
newShape = translateShape(shape,-x,-y);
newShape = rotateShape(newShape,angle);
newShape = translateShape(newShape,x,y);
end