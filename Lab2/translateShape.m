function newShape = translateShape(shape,xshift,yshift)
%translates a shape by xshift in the x direction and yshift in the y
%direction
%takes a shape as a matrix with 2 rows and shifts it by the shifts given
% Andres Reyes Garcia 02/12/2025
[r,c] = size(shape);
newShape = zeros(r,c);
newShape(1,:) = shape(1,:)+xshift;
newShape(2,:) = shape(2,:)+yshift;
end